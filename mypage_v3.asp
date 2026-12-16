<%@ Language=VBScript CodePage=65001 %>
<!--#include file="includes/asp_utf8.asp"-->
<html lang="ko">
<head>
<meta charset="utf-8"/>
<meta name="viewport" content="width=device-width,initial-scale=1.0"/>
<title>마이페이지 - ALTWELL SMART GUIDE</title>
<!--#include file="includes/fonts.asp"-->
<!--#include file="includes/main_css.asp"-->
<link rel="stylesheet" href="_css/list_v3.css?v=20261216lv3tool6"/>
<link rel="stylesheet" href="_css/mypage_v3.css?v=20261216mp3tab"/>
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
          <span class="mp3-cell-label">전체</span>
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
     V3 — UI/UX 시안. 아래 DATA 는 화면 확인용 임시 값이며
     학습 기록(ReadLog)과 아직 연결되어 있지 않다.
     ─────────────────────────────────────────────── */
  var T = { a: 't1', b: 't2', c: 't3', d: 't4', e: 't5' };

  function mk(titles, doneCount){
    var out = [];
    var i;
    for(i = 0; i < titles.length; i++) out.push({ title: titles[i], done: i < doneCount });
    return out;
  }

  var DATA = {
    guide: [
      { no: '01', tone: T.a, title: '오토십 알아보기', href: 'guide01_smartguide.asp?from=guide',
        unit: '씬', doneLabel: '학습 완료', cta: ['시작하기', '이어서 보기', '다시 보기'],
        scenes: mk(['오토십이란?', '오토십의 장점', '어떻게 구독하나요?', '결제와 배송', 'E.P와 추천포인트 발생', '구독 중 추가·갱신종료', '오토십, 이것만 기억하세요'], 7) },
      { no: '02', tone: T.b, title: '스타트팩 알아보기', href: 'guide02_smartguide.asp?from=guide',
        unit: '씬', doneLabel: '학습 완료', cta: ['시작하기', '이어서 보기', '다시 보기'],
        scenes: mk(['스타트팩이란?', '누가, 언제 구매할 수 있나요?', '스타트팩은 두 종류 입니다.', '스타트팩의 가장 큰 혜택', '추천인에게는 어떤 혜택이 있나요?', '스타트팩과 초기 승급', '왜 스타트팩을 운영할까요?', '스타트팩 핵심 내용'], 4) },
      { no: '03', tone: T.c, title: 'BASE사업자 이해하기', href: 'guide03_smartguide.asp?from=guide',
        unit: '씬', doneLabel: '학습 완료', cta: ['시작하기', '이어서 보기', '다시 보기'],
        scenes: mk(['BASE사업자란?', 'BASE사업자의 기본 구성', 'BASE사업자 본인 조건', '파트너 2명의 조건', '오토십으로 BASE사업자 만들기', 'S.E.P실적으로 BASE사업자 만들기', '파트너 실적에서 꼭 기억할 점', 'BASE사업자 자격과 보상', 'BASE사업자를 늘려야 하는 이유', 'BASE 사업자 핵심 내용'], 0) },
      { no: '04', tone: T.d, title: '추천보너스 알아보기', href: 'guide04_smartguide.asp?from=guide',
        unit: '씬', doneLabel: '학습 완료', cta: ['시작하기', '이어서 보기', '다시 보기'],
        scenes: mk(['추천보너스란 무엇일까요?', '오토십 추천보너스', '스타트팩 추천보너스', '추천관계와 포인트 산정 기준', '추천보너스 핵심 정리'], 2) },
      { no: '05', tone: T.e, title: '매칭보너스 알아보기', href: 'guide05_smartguide.asp?from=guide',
        unit: '씬', doneLabel: '학습 완료', cta: ['시작하기', '이어서 보기', '다시 보기'],
        scenes: mk(['매칭보너스란 무엇인가요?', '지위별 매칭포인트', '매칭포인트 산정 기준', '매칭포인트 지급 방식', '왜 Base 사업자를 육성할까요?', '매칭보너스 핵심 내용'], 0) }
    ],
    sim: [
      { no: '01', tone: T.a, title: '오토십 알아보기', href: 'guide01_simulator.asp',
        unit: '스텝', doneLabel: '복습 완료', cta: ['시작하기', '이어서 풀기', '다시 풀기'],
        scenes: mk(['오토십이란?', '오토십의 장점', '어떻게 구독하나요?', '결제와 배송', 'E.P와 추천포인트 발생', '구독 중 추가·갱신종료', '오토십, 이것만 기억하세요'], 7) },
      { no: '02', tone: T.b, title: '스타트팩 알아보기', href: 'guide02_simulator.asp',
        unit: '스텝', doneLabel: '복습 완료', cta: ['시작하기', '이어서 풀기', '다시 풀기'],
        scenes: mk(['스타트팩이란?', '누가, 언제 구매할 수 있나요?', '스타트팩은 두 종류 입니다.', '스타트팩의 가장 큰 혜택', '추천인에게는 어떤 혜택이 있나요?', '스타트팩과 초기 승급', '왜 스타트팩을 운영할까요?', '스타트팩 핵심 내용'], 3) },
      { no: '03', tone: T.c, title: 'BASE사업자 이해하기', href: 'guide03_simulator.asp',
        unit: '스텝', doneLabel: '복습 완료', cta: ['시작하기', '이어서 풀기', '다시 풀기'],
        scenes: mk(['BASE 본인 조건', '오토십으로 파트너 조건', 'S.E.P로 파트너 조건', '섞인 파트너 판정', '합산 SEP 판정', '이번 달 BASE 자격 만들기'], 0) },
      { no: '04', tone: T.d, title: '추천보너스 알아보기', href: 'guide04_simulator.asp',
        unit: '스텝', doneLabel: '복습 완료', cta: ['시작하기', '이어서 풀기', '다시 풀기'],
        scenes: mk(['추천보너스 조건', '오토십 추천보너스', '스타트팩 추천보너스', '추천관계와 포인트 산정 기준', '오토십 추천포인트 계산하기', '스타트팩 추천포인트 계산하기', '추천포인트 종합 문제'], 0) },
      { no: '05', tone: T.e, title: '매칭보너스 알아보기', href: 'guide05_simulator.asp',
        unit: '스텝', doneLabel: '복습 완료', cta: ['시작하기', '이어서 풀기', '다시 풀기'],
        scenes: mk(['매칭보너스 수혜 조건', '지위별 매칭보너스', '산정에서 제외되는 조건', '남은 포인트는 상위로', '매칭보너스 계산하기 (하)', '매칭보너스 계산하기 (중)', '매칭보너스 계산하기 (상)'], 0) }
    ]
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
    var all = pct(g.done + s.done, g.all + s.all);
    var rows = [['all', g.done + s.done, g.all + s.all], ['guide', g.done, g.all], ['sim', s.done, s.all]];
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

    for(i = 0; i < rows.length; i++){
      p = pct(rows[i][1], rows[i][2]);
      donut = document.getElementById('mp3-donut-' + rows[i][0]);
      bar = document.getElementById('mp3-bar-' + rows[i][0]);
      if(donut){ donut.setAttribute('data-p', p); donut.style.setProperty('--p', p); }
      if(bar) bar.style.width = p + '%';
      document.getElementById('mp3-pct-' + rows[i][0]).textContent = p;
      document.getElementById('mp3-done-' + rows[i][0]).textContent = rows[i][1];
      document.getElementById('mp3-all-' + rows[i][0]).textContent = '/' + rows[i][2];
    }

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
})();
</script>
</body>
</html>
