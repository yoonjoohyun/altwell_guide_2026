<%@ Language=VBScript CodePage=65001 %>
<!--#include file="includes/asp_utf8.asp"-->
<html lang="ko">
<head>
<meta charset="utf-8"/>
<meta name="viewport" content="width=device-width,initial-scale=1.0"/>
<title>실습 콘텐츠 - ALTWELL SMART GUIDE</title>
<!--#include file="includes/fonts.asp"-->
<!--#include file="includes/main_css.asp"-->
<link rel="stylesheet" href="_css/list_v2.css?v=20261215lv2g"/>
<link rel="stylesheet" href="_css/page_loading.css?v=20261023load7"/>
</head>
<body class="d2 page-list lv2-page lv2-sim">
<%
NavSubTitle = "실습 콘텐츠"
NavShowMypage = True
%>
<!--#include file="includes/site_nav.asp"-->
<div class="list-page" id="sim-page">
  <div class="list-wrap">
    <div class="lv2-head">
      <div class="lv2-eyebrow">PRACTICE</div>
      <div class="lp-title">풀면서 익히기</div>
      <div class="lp-desc">인터랙티브 학습 자료를 통해 가이드 영상의 내용을 복습해보세요.</div>
    </div>
    <nav class="lv2-tabs" data-cat="sim" aria-label="콘텐츠 구분">
      <a class="lv2-tab" href="<%=GuideAppRoot()%>/guide_v2.asp">가이드 영상</a>
      <a class="lv2-tab on" href="<%=GuideAppRoot()%>/sim_v2.asp" aria-current="page">실습 콘텐츠</a>
    </nav>
    <div class="lv2-panel">
    <div class="lv2-body">
      <div class="lv2-grid" id="lv2-cards">
        <a class="lv2-card entry-nav-card" href="#" data-entry-href="<%=GuideAppRoot()%>/guide01_simulator.asp">
          <span class="lv2-no">01.</span>
          <div class="lv2-main">
            <div class="lv2-title">스마트 오토십 알아보기</div>
            <div class="lv2-desc">스마트 오토십의 핵심 내용을 질문으로 복습하는 실습 콘텐츠입니다.</div>
            <div class="lv2-foot">
              <span class="lv2-meta"><svg class="lv2-ic" viewBox="0 0 24 24" aria-hidden="true"><path d="M4 20l1-4L16.5 4.5a2 2 0 0 1 3 0l0 0a2 2 0 0 1 0 3L8 19z" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linejoin="round"/></svg>챕터 7개</span>
              <span class="lv2-tag">핵심 퀴즈</span>
              <span class="lv2-go lv2-go--start" aria-hidden="true">시작하기<i></i></span>
            </div>
          </div>
        </a>
        <a class="lv2-card entry-nav-card" href="#" data-entry-href="<%=GuideAppRoot()%>/guide02_simulator.asp">
          <span class="lv2-no">02.</span>
          <div class="lv2-main">
            <div class="lv2-title">스타트팩 알아보기</div>
            <div class="lv2-desc">'누벨마리', '시그니처'스타트팩의 핵심 내용을 질문으로 복습하는 실습 콘텐츠입니다.</div>
            <div class="lv2-foot">
              <span class="lv2-meta"><svg class="lv2-ic" viewBox="0 0 24 24" aria-hidden="true"><path d="M4 20l1-4L16.5 4.5a2 2 0 0 1 3 0l0 0a2 2 0 0 1 0 3L8 19z" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linejoin="round"/></svg>챕터 8개</span>
              <span class="lv2-tag">핵심 퀴즈</span>
              <span class="lv2-go lv2-go--start" aria-hidden="true">시작하기<i></i></span>
            </div>
          </div>
        </a>
        <a class="lv2-card entry-nav-card" href="#" data-entry-href="<%=GuideAppRoot()%>/guide03_simulator.asp">
          <span class="lv2-no">03.</span>
          <div class="lv2-main">
            <div class="lv2-title">BASE사업자 이해하기</div>
            <div class="lv2-desc">본인·파트너 조건을 퀴즈로 복습한 뒤, 이번 달 BASE사업자 자격 달성 여부를 판정하는 실습 콘텐츠입니다.</div>
            <div class="lv2-foot">
              <span class="lv2-meta"><svg class="lv2-ic" viewBox="0 0 24 24" aria-hidden="true"><path d="M4 20l1-4L16.5 4.5a2 2 0 0 1 3 0l0 0a2 2 0 0 1 0 3L8 19z" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linejoin="round"/></svg>챕터 6개</span>
              <span class="lv2-tag">조건 판단</span>
              <span class="lv2-go lv2-go--start" aria-hidden="true">시작하기<i></i></span>
            </div>
          </div>
        </a>
        <a class="lv2-card entry-nav-card" href="#" data-entry-href="<%=GuideAppRoot()%>/guide04_simulator.asp">
          <span class="lv2-no">04.</span>
          <div class="lv2-main">
            <div class="lv2-title">추천보너스 알아보기</div>
            <div class="lv2-desc">추천보너스의 핵심을 퀴즈로 복습한 뒤, 가상 피라미드에서 멤버별 조건을 직접 선택해 추천포인트를 만들어 보는 실습 콘텐츠입니다.</div>
            <div class="lv2-foot">
              <span class="lv2-meta"><svg class="lv2-ic" viewBox="0 0 24 24" aria-hidden="true"><path d="M4 20l1-4L16.5 4.5a2 2 0 0 1 3 0l0 0a2 2 0 0 1 0 3L8 19z" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linejoin="round"/></svg>챕터 7개</span>
              <span class="lv2-tag">조건 선택</span>
              <span class="lv2-go lv2-go--start" aria-hidden="true">시작하기<i></i></span>
            </div>
          </div>
        </a>
        <a class="lv2-card entry-nav-card" href="#" data-entry-href="<%=GuideAppRoot()%>/guide05_simulator.asp">
          <span class="lv2-no">05.</span>
          <div class="lv2-main">
            <div class="lv2-title">매칭보너스 알아보기</div>
            <div class="lv2-desc">매칭보너스의 핵심을 퀴즈로 복습한 뒤, 0~3대 조직도에서 본인에게 들어올 매칭보너스를 직접 계산해 보는 실습 콘텐츠입니다.</div>
            <div class="lv2-foot">
              <span class="lv2-meta"><svg class="lv2-ic" viewBox="0 0 24 24" aria-hidden="true"><path d="M4 20l1-4L16.5 4.5a2 2 0 0 1 3 0l0 0a2 2 0 0 1 0 3L8 19z" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linejoin="round"/></svg>챕터 7개</span>
              <span class="lv2-tag">하 · 중 · 상</span>
              <span class="lv2-go lv2-go--start" aria-hidden="true">시작하기<i></i></span>
            </div>
          </div>
        </a>
      </div>
    </div>
    </div>
  </div>
<!--#include file="includes/list_footer.asp"-->
</div>
<!--#include file="includes/list_entry_nav.js.asp"-->
</body>
</html>
