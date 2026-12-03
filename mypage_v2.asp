<%@ Language=VBScript CodePage=65001 %>
<!--#include file="includes/asp_utf8.asp"-->
<html lang="ko">
<head>
<meta charset="utf-8"/>
<meta name="viewport" content="width=device-width,initial-scale=1.0"/>
<title>마이페이지 - ALTWELL SMART GUIDE</title>
<!--#include file="includes/fonts.asp"-->
<!--#include file="includes/main_css.asp"-->
<link rel="stylesheet" href="_css/mypage_v2.css?v=20261202v2a"/>
</head>
<body class="d2 page-list mp2-page">
<%
NavSubTitle = "마이페이지"
NavShowMypage = False
%>
<!--#include file="includes/site_nav.asp"-->
<div class="list-page" id="mypage">
  <div class="list-wrap">
    <div class="lp-head">
      <div class="lp-title">마이페이지</div>
      <div class="lp-desc">가이드 영상과 실습 콘텐츠의 학습 현황을 한눈에 확인하고, 이어서 학습해 보세요.</div>
    </div>

    <!-- 학습 현황 요약 -->
    <section class="mp2-summary" aria-label="학습 현황 요약">
      <div class="mp2-overall">
        <div class="mp2-ring" id="mp2-ring" role="img" aria-label="전체 학습 진행률">
          <div class="mp2-ring-in"><b id="mp2-ring-pct">0</b><span>%</span></div>
        </div>
        <div class="mp2-overall-txt">
          <div class="mp2-kicker">전체 학습 진행률</div>
          <div class="mp2-mini">
            <div class="mp2-mini-row">
              <span class="mp2-mini-label">가이드 영상</span>
              <span class="mp2-mini-bar"><i id="mp2-bar-guide"></i></span>
              <span class="mp2-mini-num" id="mp2-num-guide">0/0</span>
            </div>
            <div class="mp2-mini-row">
              <span class="mp2-mini-label">실습 콘텐츠</span>
              <span class="mp2-mini-bar"><i id="mp2-bar-sim" class="is-sim"></i></span>
              <span class="mp2-mini-num" id="mp2-num-sim">0/0</span>
            </div>
          </div>
        </div>
      </div>
      <a class="mp2-resume" id="mp2-resume" href="#">
        <span class="mp2-resume-kicker">이어서 학습하기</span>
        <span class="mp2-resume-lesson" id="mp2-resume-lesson"></span>
        <span class="mp2-resume-scene" id="mp2-resume-scene"></span>
        <span class="mp2-resume-go">바로 이어서 보기<i aria-hidden="true"></i></span>
      </a>
    </section>

    <nav class="lp-section-tabs mp2-tabs" role="tablist" aria-label="콘텐츠 구분">
      <button type="button" class="lp-st on" role="tab" aria-selected="true" data-cat="guide">가이드 영상<span class="mp2-tab-count" id="mp2-tc-guide"></span></button>
      <button type="button" class="lp-st" role="tab" aria-selected="false" data-cat="sim">실습 콘텐츠<span class="mp2-tab-count" id="mp2-tc-sim"></span></button>
    </nav>

    <div class="lp-panel">
      <div class="lp-panel-inner">
        <div class="mp2-toolbar">
          <div class="mp2-filters" role="group" aria-label="학습 상태 필터">
            <button type="button" class="mp2-fl on" data-filter="all">전체</button>
            <button type="button" class="mp2-fl" data-filter="ing">학습 중</button>
            <button type="button" class="mp2-fl" data-filter="done">완료</button>
            <button type="button" class="mp2-fl" data-filter="todo">시작 전</button>
          </div>
          <div class="mp2-legend" aria-hidden="true">
            <span><i class="lg-done"></i>완료</span>
            <span><i class="lg-next"></i>다음 학습</span>
            <span><i class="lg-todo"></i>미완료</span>
          </div>
        </div>
        <div id="mp2-list"></div>
        <div class="mp2-empty" id="mp2-empty" hidden>해당하는 학습 내용이 없습니다.</div>
      </div>
    </div>
  </div>
<!--#include file="includes/list_footer.asp"-->
</div>
<script>
(function(){
  /* ───────────────────────────────────────────────
     V2 — UI/UX 시안. 아래 DATA 는 화면 확인용 임시 값이며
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
        scenes: mk(['매칭보너스 수혜 조건', '지위별 매칭보너스', '산정에서 제외되는 조건', '남은 포인트는 상위로', '매칭보너스 계산하기 (하)', '매칭보너스 계산하기 (상)'], 0) }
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
    var ring = document.getElementById('mp2-ring');
    var resume = document.getElementById('mp2-resume');
    var cats = ['guide', 'sim'];
    var found = null;
    var c;
    var i;
    var lesson;
    var idx;

    ring.style.setProperty('--p', all);
    document.getElementById('mp2-ring-pct').textContent = all;
    document.getElementById('mp2-bar-guide').style.width = pct(g.done, g.all) + '%';
    document.getElementById('mp2-bar-sim').style.width = pct(s.done, s.all) + '%';
    document.getElementById('mp2-num-guide').textContent = g.done + '/' + g.all;
    document.getElementById('mp2-num-sim').textContent = s.done + '/' + s.all;
    document.getElementById('mp2-tc-guide').textContent = g.done + '/' + g.all;
    document.getElementById('mp2-tc-sim').textContent = s.done + '/' + s.all;

    /* 이어서 학습: 학습 중인 레슨 우선, 없으면 첫 미시작 레슨 */
    for(c = 0; c < cats.length && !found; c++){
      for(i = 0; i < DATA[cats[c]].length; i++){
        lesson = DATA[cats[c]][i];
        if(statusOf(lesson) === 'ing'){ found = { cat: cats[c], lesson: lesson }; break; }
      }
    }
    for(c = 0; c < cats.length && !found; c++){
      for(i = 0; i < DATA[cats[c]].length; i++){
        lesson = DATA[cats[c]][i];
        if(statusOf(lesson) === 'todo'){ found = { cat: cats[c], lesson: lesson }; break; }
      }
    }
    if(found){
      idx = nextIndex(found.lesson);
      resume.hidden = false;
      resume.href = sceneHref(found.lesson, idx);
      document.getElementById('mp2-resume-lesson').textContent =
        (found.cat === 'guide' ? '가이드 영상' : '실습 콘텐츠') + ' · ' + found.lesson.title;
      document.getElementById('mp2-resume-scene').textContent = (idx + 1) + '. ' + found.lesson.scenes[idx].title;
    }else{
      resume.hidden = true;
    }
  }

  /* ── 레슨 카드 ── */
  function renderLesson(lesson, open){
    var st = statusOf(lesson);
    var done = countDone(lesson.scenes);
    var total = lesson.scenes.length;
    var next = nextIndex(lesson);
    var art = el('article', 'mp2-lesson is-' + st + (open ? ' is-open' : ''));
    var head = el('button', 'mp2-lesson-head');
    var no = el('span', 'mp2-no ' + lesson.tone, lesson.no);
    var info = el('span', 'mp2-info');
    var prog = el('span', 'mp2-prog');
    var bar = el('span', 'mp2-bar');
    var fill = el('i');
    var chip = el('span', 'mp2-state', st === 'done' ? lesson.doneLabel : (st === 'ing' ? '학습 중' : '시작 전'));
    var chev = el('span', 'mp2-chev');
    var body = el('div', 'mp2-body');
    var inner = el('div', 'mp2-body-in');
    var ol = el('ol', 'mp2-steps');
    var foot = el('div', 'mp2-foot');
    var cta = el('a', 'mp2-cta');
    var i;
    var li;
    var a;
    var mark;
    var name;
    var tag;

    head.type = 'button';
    head.setAttribute('aria-expanded', open ? 'true' : 'false');
    info.appendChild(el('span', 'mp2-name', lesson.title));
    info.appendChild(el('span', 'mp2-sub', '총 ' + total + '개 ' + lesson.unit + ' · ' + done + '개 완료'));
    fill.style.width = pct(done, total) + '%';
    bar.appendChild(fill);
    prog.appendChild(bar);
    prog.appendChild(el('span', 'mp2-num', done + '/' + total));
    head.appendChild(no);
    head.appendChild(info);
    head.appendChild(prog);
    head.appendChild(chip);
    head.appendChild(chev);
    head.addEventListener('click', function(){
      var isOpen = art.classList.toggle('is-open');
      head.setAttribute('aria-expanded', isOpen ? 'true' : 'false');
    });

    for(i = 0; i < total; i++){
      li = el('li');
      a = el('a', 'mp2-step' + (lesson.scenes[i].done ? ' is-done' : '') + (i === next && st === 'ing' ? ' is-next' : ''));
      a.href = sceneHref(lesson, i);
      mark = el('span', 'mp2-mark', lesson.scenes[i].done ? '' : String(i + 1));
      name = el('span', 'mp2-step-name', lesson.scenes[i].title);
      a.appendChild(mark);
      a.appendChild(name);
      if(i === next && st === 'ing'){
        tag = el('span', 'mp2-step-tag', '다음');
        a.appendChild(tag);
      }
      li.appendChild(a);
      ol.appendChild(li);
    }

    cta.href = st === 'ing' ? sceneHref(lesson, next) : lesson.href;
    cta.textContent = st === 'todo' ? lesson.cta[0] : (st === 'ing' ? lesson.cta[1] : lesson.cta[2]);
    cta.className = 'mp2-cta' + (st === 'done' ? ' is-ghost' : '');
    foot.appendChild(cta);

    inner.appendChild(ol);
    inner.appendChild(foot);
    body.appendChild(inner);
    art.appendChild(head);
    art.appendChild(body);
    return art;
  }

  function render(){
    var host = document.getElementById('mp2-list');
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
    document.getElementById('mp2-empty').hidden = shown > 0;
  }

  document.querySelectorAll('.lp-st[data-cat]').forEach(function(btn){
    btn.addEventListener('click', function(){
      document.querySelectorAll('.lp-st[data-cat]').forEach(function(b){
        b.classList.remove('on');
        b.setAttribute('aria-selected', 'false');
      });
      btn.classList.add('on');
      btn.setAttribute('aria-selected', 'true');
      state.cat = btn.getAttribute('data-cat');
      render();
    });
  });

  document.querySelectorAll('.mp2-fl').forEach(function(btn){
    btn.addEventListener('click', function(){
      document.querySelectorAll('.mp2-fl').forEach(function(b){ b.classList.remove('on'); });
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
