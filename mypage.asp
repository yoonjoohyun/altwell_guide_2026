<%@ Language=VBScript CodePage=65001 %>
<!--#include file="includes/asp_utf8.asp"-->
<html lang="ko">
<head>
<meta charset="utf-8"/>
<meta name="viewport" content="width=device-width,initial-scale=1.0"/>
<title>마이페이지 - ALTWELL SMART GUIDE</title>
<!--#include file="includes/fonts.asp"-->
<!--#include file="includes/main_css.asp"-->
<link rel="stylesheet" href="_css/list.css?v=20261216final"/>
<link rel="stylesheet" href="_css/mypage.css?v=20261218m1"/>
</head>
<body class="d2 page-list lv3-page mp3-page">
<%
NavSubTitle = "마이페이지"
NavShowMypage = True
NavMypageAsList = True
%>
<!--#include file="includes/site_nav.asp"-->
<div class="list-page" id="mypage">
  <div class="list-wrap">
    <header class="lv3-head">
      <div class="lv3-eyebrow">MY LEARNING</div>
      <h1 class="lv3-title"><em>나의</em> 학습 현황</h1>
      <p class="lv3-desc">가이드 영상과 실습 콘텐츠의 학습 현황을 한눈에 확인하고, 이어서 학습해 보세요.</p>
    </header>

    <!-- 학습 현황 요약 -->
    <section class="mp3-summary" aria-label="학습 현황 요약">
      <div class="mp3-cell is-all" id="mp3-cell-all">
        <span class="mp3-wv" aria-hidden="true"><span class="mp3-wv-in mp3-wv-fill"></span></span>
        <span class="mp3-all-body" id="mp3-all-body">
          <span class="mp3-cell-label" id="mp3-all-label">전체</span>
          <span class="mp3-all-pct"><b id="mp3-pct-all">0</b><em>%</em></span>
          <span class="mp3-cell-count"><b id="mp3-done-all">0</b><span id="mp3-all-all">/0</span></span>
        </span>
      </div>
      <div class="mp3-subcells">
      <div class="mp3-cell">
        <span class="mp3-donut" id="mp3-donut-guide" role="img" aria-label="가이드 영상 진행률"><span class="mp3-donut-in"><b id="mp3-pct-guide">0</b><em>%</em></span></span>
        <span class="mp3-cell-label">가이드 영상</span>
        <span class="mp3-cell-count"><b id="mp3-done-guide">0</b><span id="mp3-all-guide">/0</span></span>
        <span class="mp3-cell-bar"><i id="mp3-bar-guide"></i></span>
      </div>
      <div class="mp3-cell is-sim">
        <span class="mp3-donut" id="mp3-donut-sim" role="img" aria-label="실습 콘텐츠 진행률"><span class="mp3-donut-in"><b id="mp3-pct-sim">0</b><em>%</em></span></span>
        <span class="mp3-cell-label">실습 콘텐츠</span>
        <span class="mp3-cell-count"><b id="mp3-done-sim">0</b><span id="mp3-all-sim">/0</span></span>
        <span class="mp3-cell-bar"><i id="mp3-bar-sim"></i></span>
      </div>
      </div>
    </section>

    <nav class="lv3-tabs" role="tablist" aria-label="콘텐츠 구분">
      <button type="button" class="lv3-tab tab-g on" role="tab" aria-selected="true" data-cat="guide">영상 학습 현황</button>
      <button type="button" class="lv3-tab tab-s" role="tab" aria-selected="false" data-cat="sim">실습 콘텐츠 현황</button>
    </nav>

    <div class="mp3-panel">
      <div class="mp3-filters" role="group" aria-label="학습 상태 필터">
        <button type="button" class="mp3-fl on" data-filter="all">전체</button>
        <button type="button" class="mp3-fl" data-filter="ing">학습 중</button>
        <button type="button" class="mp3-fl" data-filter="done">완료</button>
        <button type="button" class="mp3-fl" data-filter="todo">시작 전</button>
      </div>
      <div id="mp3-list"></div>
      <div class="mp3-empty" id="mp3-empty" hidden>해당하는 학습 내용이 없습니다.</div>
    </div>
  </div>
<!--#include file="includes/list_footer.asp"-->
</div>
<script>
(function(){
  /* ───────────────────────────────────────────────
     나중에 DB(ReadLog)에서 완료된 씬 기록을 받아
     DONE_MAP에 "구분_영상번호_씬번호": 1 형태로 넣어주면
     해당 씬만 완료(done: true)로 표시된다.
     예시: var DONE_MAP = { "guide_1_1": 1, "guide_1_3": 1, "sim_2_1": 1 };
     ─────────────────────────────────────────────── */
  
  <%
	Set clsCon = Server.CreateObject("ComMTS.clsMTS")
	Set rs = Server.CreateObject("ADODB.RecordSet")

	conStr = Application("ConnectionString")

	sql = " SELECT a.id_num, section, div from t_bzguide_sub a,  t_bzguide_info b where member_no='"& session("gvuserid") &"' and a.id_num=b.id_num order by div, a.id_num, section "

	retVal = clsCon.GetRecordSet(conStr, sql)

	If retVal Then
		Set rs = clsCon.Rs
		clsCon.Rs.Close()
	End If

	If rs.EOF Then
  %>
  var DONE_MAP = window.DONE_MAP || {};
  <%
  else
  %>
  var DONE_MAP = {
	<%
	do until rs.eof 
		if rs("div")="m" Then
			div_txt="guide"
		else
			div_txt="sim"
		end if
		id_num=rs("id_num")
		section=rs("section")
	%>
	  "<%=div_txt%>_<%=id_num%>_<%=section%>": 1,
	<%
	rs.movenext
	loop
	%>
	
	
  };
  <%
  end if
  %>
  var T = { a: 't1', b: 't2', c: 't3', d: 't4', e: 't5' };

  function mk(cat, no, titles){
    var lessonNum = parseInt(no, 10);
    var out = [];
    var i;
    var key;
    for(i = 0; i < titles.length; i++){
      key = cat + '_' + lessonNum + '_' + (i + 1);
      out.push({
        title: titles[i],
        done: !!(DONE_MAP && DONE_MAP[key])
      });
    }
    return out;
  }

<%
Function JsEscape(ByVal rawVal)
  Dim s
  s = "" & rawVal
  s = Replace(Replace(s, vbCrLf, " "), vbLf, " ")
  s = Replace(s, "\", "\\")
  s = Replace(s, "'", "\'")
  JsEscape = s
End Function

Function GetToneBySeq(ByVal seq)
  Select Case seq
    Case 1 : GetToneBySeq = "T.a"
    Case 2 : GetToneBySeq = "T.b"
    Case 3 : GetToneBySeq = "T.c"
    Case 4 : GetToneBySeq = "T.d"
    Case 5 : GetToneBySeq = "T.e"
    Case Else : GetToneBySeq = "T.a"
  End Select
End Function

Function RenderLessonList(ByVal divCode, ByVal jsKey, ByVal modeType)
  Dim conStr
  Dim clsCon, retVal, rsInfo
  Dim clsSec, retSec, rsSec
  Dim sqlInfo, sqlSec
  Dim seq, noStr, toneStr, hrefStr, unitStr, doneLabelStr, ctaStr
  Dim idNum, safeTitle, secArrStr, secTitle, outStr
  Dim firstItem, firstSec

  conStr = Application("ConnectionString")

  Set clsCon = Server.CreateObject("ComMTS.clsMTS")
  Set rsInfo = Server.CreateObject("ADODB.RecordSet")

  sqlInfo = " SELECT MAX(I.idx) AS idx, " & _
            "        I.id_num, " & _
            "        MAX(I.title) AS title, " & _
            "        I.div, " & _
            "        MAX(I.video_content) AS video_content, " & _
            "        MAX(I.play_time) AS play_time, " & _
            "        MAX(I.use_yn) AS use_yn " & _
            " FROM t_bzguide_info I WITH(NOLOCK) " & _
            " WHERE I.div = '" & Replace(divCode, "'", "''") & "' " & _
            " GROUP BY I.id_num, I.div " & _
            " ORDER BY I.id_num ASC, MAX(I.idx) DESC "

  outStr = jsKey & ": [" & vbCrLf
  seq = 0
  firstItem = True

  retVal = clsCon.GetRecordSet(conStr, sqlInfo)
  If retVal Then
    Set rsInfo = clsCon.Rs

    Do While Not rsInfo.EOF
      seq = seq + 1
      noStr = Right("0" & CStr(seq), 2)
      toneStr = GetToneBySeq(seq)
      idNum = CLng(rsInfo("id_num"))
      safeTitle = JsEscape(rsInfo("title"))

      If modeType = "guide" Then
        hrefStr = "guide" & noStr & "_smartguide.asp?from=guide"
        unitStr = "씬"
        doneLabelStr = "학습 완료"
        ctaStr = "['시작하기', '이어서 보기', '다시 보기']"
      Else
        hrefStr = "guide" & noStr & "_simulator.asp"
        unitStr = "스텝"
        doneLabelStr = "복습 완료"
        ctaStr = "['시작하기', '이어서 풀기', '다시 풀기']"
      End If

      ' 해당 id_num의 섹션 목록 조회
      sqlSec = " SELECT section, section_name " & _
               " FROM t_bzguide_section WITH(NOLOCK) " & _
               " WHERE id_num = " & idNum & " " & _
               " ORDER BY section ASC "

      Set clsSec = Server.CreateObject("ComMTS.clsMTS")
      Set rsSec = Server.CreateObject("ADODB.RecordSet")

      secArrStr = ""
      firstSec = True

      retSec = clsSec.GetRecordSet(conStr, sqlSec)
      If retSec Then
        Set rsSec = clsSec.Rs
        Do While Not rsSec.EOF
          secTitle = JsEscape(rsSec("section_name"))
          If Not firstSec Then secArrStr = secArrStr & ", "
          secArrStr = secArrStr & "'" & secTitle & "'"
          firstSec = False
          rsSec.MoveNext
        Loop
        If Not rsSec Is Nothing Then
          If rsSec.State <> 0 Then rsSec.Close()
        End If
      End If
      Set rsSec = Nothing
      Set clsSec = Nothing

      If Not firstItem Then outStr = outStr & "," & vbCrLf

      outStr = outStr & "  { no: '" & noStr & "', tone: " & toneStr & ", title: '" & safeTitle & "', href: '" & hrefStr & "', " & _
               "unit: '" & unitStr & "', doneLabel: '" & doneLabelStr & "', cta: " & ctaStr & ", " & _
               "scenes: mk('" & modeType & "', " & idNum & ", [" & secArrStr & "]) }"

      firstItem = False
      rsInfo.MoveNext
    Loop

    If Not rsInfo Is Nothing Then
      If rsInfo.State <> 0 Then rsInfo.Close()
    End If
  End If

  Set rsInfo = Nothing
  Set clsCon = Nothing

  outStr = outStr & vbCrLf & "]"
  RenderLessonList = outStr
End Function
%>

  var DATA = {
	<%= RenderLessonList("m", "guide", "guide") %>,
	<%= RenderLessonList("s", "sim", "sim") %>
  };

  var state = { cat: 'guide', filter: 'all' };

  function countDone(list){
    var n = 0;
    var i;
    for(i = 0; i < list.length; i++) if(list[i].done) n++;
    return n;
  }

  function statusOf(lesson){
    var d = countDone(lesson.scenes);
    if(d === 0) return 'todo';
    if(d === lesson.scenes.length) return 'done';
    return 'ing';
  }

  function nextIndex(lesson){
    var i;
    for(i = 0; i < lesson.scenes.length; i++) if(!lesson.scenes[i].done) return i;
    return -1;
  }

  function sceneHref(lesson, index){
    return lesson.href + (lesson.href.indexOf('?') >= 0 ? '&' : '?') + 'scene=' + (index + 1);
  }

  function totals(cat){
    var done = 0;
    var all = 0;
    var i;
    for(i = 0; i < DATA[cat].length; i++){
      done += countDone(DATA[cat][i].scenes);
      all += DATA[cat][i].scenes.length;
    }
    return { done: done, all: all };
  }

  function lessonTotals(cat){
    var done = 0;
    var all = DATA[cat].length;
    var i;
    for(i = 0; i < all; i++){
      if(statusOf(DATA[cat][i]) === 'done') done++;
    }
    return { done: done, all: all };
  }

  function pct(a, b){
    return b ? Math.round(a / b * 100) : 0;
  }

  function el(tag, cls, text){
    var node = document.createElement(tag);
    if(cls) node.className = cls;
    if(text != null) node.textContent = text;
    return node;
  }

  /* ── 요약 ── */
  function renderSummary(){
    var g = totals('guide');
    var s = totals('sim');
    var gl = lessonTotals('guide');
    var sl = lessonTotals('sim');
    var rows = [
      ['all', g.done + s.done, g.all + s.all, gl.done + sl.done, gl.all + sl.all],
      ['guide', g.done, g.all, gl.done, gl.all],
      ['sim', s.done, s.all, sl.done, sl.all]
    ];
    var i;
    var p;
    var donut;
    var bar;
    var cell = document.getElementById('mp3-cell-all');
    var body = document.getElementById('mp3-all-body');
    var old = cell.querySelector('.mp3-wv.is-text');
    var wv;
    var wvin;
    var clone;
    var ids;
    var k;
    var isFull;

    for(i = 0; i < rows.length; i++){
      p = pct(rows[i][1], rows[i][2]);
      donut = document.getElementById('mp3-donut-' + rows[i][0]);
      bar = document.getElementById('mp3-bar-' + rows[i][0]);
      if(donut){ donut.setAttribute('data-p', p); donut.style.setProperty('--p', p); }
      if(bar) bar.style.width = p + '%';
      document.getElementById('mp3-pct-' + rows[i][0]).textContent = p;
      document.getElementById('mp3-done-' + rows[i][0]).textContent = rows[i][3];
      document.getElementById('mp3-all-' + rows[i][0]).textContent = '/' + rows[i][4];
    }

    /* 100% 달성: 라벨 교체 + 물결 없이 채움 */
    isFull = pct(rows[0][1], rows[0][2]) >= 100;
    document.getElementById('mp3-all-label').textContent = isFull ? '모든 학습 완료' : '전체';
    cell.classList.toggle('is-full', isFull);   /* 100%는 처음부터 물결 없이 평평하게 차오름 */

    /* 전체 카드: 흰 글자 복제본을 채움 영역에만 보이게 겹친다 */
    if(old) cell.removeChild(old);
    clone = body.cloneNode(true);
    ids = clone.querySelectorAll('[id]');
    for(k = 0; k < ids.length; k++) ids[k].removeAttribute('id');
    clone.removeAttribute('id');
    clone.classList.add('is-on');
    clone.setAttribute('aria-hidden', 'true');
    wv = document.createElement('span');
    wv.className = 'mp3-wv is-text';
    wv.setAttribute('aria-hidden', 'true');
    wvin = document.createElement('span');
    wvin.className = 'mp3-wv-in';
    wvin.appendChild(clone);
    wv.appendChild(wvin);
    cell.appendChild(wv);
    window.requestAnimationFrame(function(){
      cell.style.setProperty('--p', pct(g.done + s.done, g.all + s.all));
    });
  }

  /* ── 레슨 행 ── */
  function renderLesson(lesson, open){
    var st = statusOf(lesson);
    var done = countDone(lesson.scenes);
    var total = lesson.scenes.length;
    var next = nextIndex(lesson);
    var art = el('article', 'mp3-lesson is-' + st + (open ? ' is-open' : ''));
    var head = el('button', 'mp3-head');
    var txt = el('span', 'mp3-txt');
    var meta = el('span', 'mp3-meta');
    var prog = el('span', 'mp3-prog');
    var bar = el('span', 'mp3-bar');
    var fill = el('i');
    var side = el('span', 'mp3-side');
    var body = el('div', 'mp3-body');
    var inner = el('div', 'mp3-body-in');
    var ol = el('ol', 'mp3-steps');
    var foot = el('div', 'mp3-foot');
    var cta = el('a', 'mp3-cta');
    var i;
    var li;
    var a;
    var tag;

    head.type = 'button';
    head.setAttribute('aria-expanded', open ? 'true' : 'false');
    meta.appendChild(el('b', null, st === 'done' ? lesson.doneLabel : (st === 'ing' ? '학습 중' : '시작 전')));
    meta.appendChild(el('span', 'mp3-meta-sub', '총 ' + total + '개 ' + lesson.unit + ' · ' + done + '개 완료'));
    txt.appendChild(el('span', 'mp3-name', lesson.title));
    txt.appendChild(meta);
    fill.style.width = pct(done, total) + '%';
    bar.appendChild(fill);
    prog.appendChild(bar);
    prog.appendChild(el('span', 'mp3-num', done + '/' + total));
    side.appendChild(el('span', 'mp3-chev'));
    head.appendChild(el('span', 'mp3-no', lesson.no));
    head.appendChild(txt);
    head.appendChild(prog);
    head.appendChild(side);
    head.addEventListener('click', function(){
      var isOpen = art.classList.toggle('is-open');
      head.setAttribute('aria-expanded', isOpen ? 'true' : 'false');
    });

    for(i = 0; i < total; i++){
      li = el('li');
      a = el('a', 'mp3-step' + (lesson.scenes[i].done ? ' is-done' : '') + (i === next && st === 'ing' ? ' is-next' : ''));
      a.href = sceneHref(lesson, i);
      a.appendChild(el('span', 'mp3-mark', lesson.scenes[i].done ? '' : String(i + 1)));
      a.appendChild(el('span', 'mp3-step-name', lesson.scenes[i].title));
      if(i === next && st === 'ing'){
        tag = el('div', 'mp3-step-tag', 'Continue');
        tag.appendChild(el('div', 'mp3-step-tag-arr'));
        a.insertBefore(tag, a.firstChild);
      }
      li.appendChild(a);
      ol.appendChild(li);
    }

    cta.href = st === 'ing' ? sceneHref(lesson, next) : lesson.href;
    cta.textContent = st === 'todo' ? lesson.cta[0] : (st === 'ing' ? lesson.cta[1] : lesson.cta[2]);
    cta.className = 'mp3-cta' + (st === 'done' ? ' is-ghost' : '');
    foot.appendChild(cta);

    inner.appendChild(ol);
    inner.appendChild(foot);
    body.appendChild(inner);
    art.appendChild(head);
    art.appendChild(body);
    return art;
  }

  function render(){
    var host = document.getElementById('mp3-list');
    var list = DATA[state.cat];
    var shown = 0;
    var firstIng = -1;
    var i;
    var open;
    host.innerHTML = '';
    for(i = 0; i < list.length; i++){
      if(firstIng < 0 && statusOf(list[i]) === 'ing') firstIng = i;
    }
    for(i = 0; i < list.length; i++){
      if(state.filter !== 'all' && statusOf(list[i]) !== state.filter) continue;
      open = (i === firstIng) || (firstIng < 0 && shown === 0 && state.filter !== 'all');
      host.appendChild(renderLesson(list[i], open));
      shown++;
    }
    document.getElementById('mp3-empty').hidden = shown > 0;
  }

  /* 도넛(모바일은 바): 해당 카테고리 탭이 활성화될 때 0에서부터 다시 차오른다 */
  function refill(k){
    var d = document.getElementById('mp3-donut-' + k);
    var bar = document.getElementById('mp3-bar-' + k);
    var v;
    if(d){
      v = d.getAttribute('data-p') || 0;
      d.style.transition = 'none';
      d.style.setProperty('--p', 0);
      void d.offsetWidth;
      d.style.transition = '';
      d.style.setProperty('--p', v);
    }
    if(bar){
      v = bar.style.width;
      bar.style.transition = 'none';
      bar.style.width = '0%';
      void bar.offsetWidth;
      bar.style.transition = '';
      bar.style.width = v;
    }
  }

  document.querySelectorAll('.lv3-tab[data-cat]').forEach(function(btn){
    btn.addEventListener('click', function(){
      var same = btn.classList.contains('on');
      document.querySelectorAll('.lv3-tab[data-cat]').forEach(function(b){
        b.classList.remove('on');
        b.setAttribute('aria-selected', 'false');
      });
      btn.classList.add('on');
      btn.setAttribute('aria-selected', 'true');
      state.cat = btn.getAttribute('data-cat');
      document.body.classList.toggle('lv3-sim', state.cat === 'sim');
      render();
      if(!same) refill(state.cat);
    });
  });

  document.querySelectorAll('.mp3-fl').forEach(function(btn){
    btn.addEventListener('click', function(){
      document.querySelectorAll('.mp3-fl').forEach(function(b){ b.classList.remove('on'); });
      btn.classList.add('on');
      state.filter = btn.getAttribute('data-filter');
      render();
    });
  });

  renderSummary();
  render();
  /* 최초 진입: 가이드 영상 · 실습 콘텐츠 현황도 게이지가 0에서부터 차오르게 */
  refill('guide');
  refill('sim');
})();
</script>
</body>
</html>
