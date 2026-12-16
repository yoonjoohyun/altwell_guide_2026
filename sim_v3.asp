<%@ Language=VBScript CodePage=65001 %>
<!--#include file="includes/asp_utf8.asp"-->
<html lang="ko">
<head>
<meta charset="utf-8"/>
<meta name="viewport" content="width=device-width,initial-scale=1.0"/>
<title>실습 콘텐츠 - ALTWELL SMART GUIDE</title>
<!--#include file="includes/fonts.asp"-->
<!--#include file="includes/main_css.asp"-->
<link rel="stylesheet" href="_css/list_v3.css?v=20261216lv3tool6"/>
<link rel="stylesheet" href="_css/page_loading.css?v=20261023load7"/>
</head>
<body class="d2 page-list lv3-page lv3-sim">
<%
NavSubTitle = "실습 콘텐츠"
NavShowMypage = True
%>
<!--#include file="includes/site_nav.asp"-->
<div class="list-page" id="sim-page">
  <div class="list-wrap">
    <header class="lv3-head">
      <div class="lv3-eyebrow">PRACTICE</div>
      <h1 class="lv3-title"><em>풀면서</em> 익히기</h1>
      <p class="lv3-desc">인터랙티브 학습 자료를 통해 가이드 영상의 내용을 복습해보세요.</p>
    </header>
    <nav class="lv3-tabs" aria-label="콘텐츠 구분">
      <a class="lv3-tab tab-g" href="<%=GuideAppRoot()%>/guide_v3.asp">가이드 영상</a>
      <a class="lv3-tab tab-s on" href="<%=GuideAppRoot()%>/sim_v3.asp" aria-current="page">실습 콘텐츠</a>
    </nav>
<!--#include file="includes/list_toolbar_v3.asp"-->
    <ol class="lv3-list">
      <li>
        <a class="lv3-row entry-nav-card" href="#" data-entry-href="<%=GuideAppRoot()%>/guide01_simulator.asp">
          <span class="lv3-no">01</span>
          <span class="lv3-txt">
            <span class="lv3-name">스마트 오토십 알아보기</span>
            <span class="lv3-sum">스마트 오토십의 핵심 내용을 질문으로 복습하는 실습 콘텐츠입니다.</span>
            <span class="lv3-meta"><b>실습</b><span class="lv3-meta-sub">챕터 7개 · 핵심 퀴즈</span></span>
          </span>
          <span class="lv3-side">
            <span class="lv3-arrow" aria-hidden="true"></span>
          </span>
        </a>
      </li>
      <li>
        <a class="lv3-row entry-nav-card" href="#" data-entry-href="<%=GuideAppRoot()%>/guide02_simulator.asp">
          <span class="lv3-no">02</span>
          <span class="lv3-txt">
            <span class="lv3-name">스타트팩 알아보기</span>
            <span class="lv3-sum">'누벨마리', '시그니처'스타트팩의 핵심 내용을 질문으로 복습하는 실습 콘텐츠입니다.</span>
            <span class="lv3-meta"><b>실습</b><span class="lv3-meta-sub">챕터 8개 · 핵심 퀴즈</span></span>
          </span>
          <span class="lv3-side">
            <span class="lv3-arrow" aria-hidden="true"></span>
          </span>
        </a>
      </li>
      <li>
        <a class="lv3-row entry-nav-card" href="#" data-entry-href="<%=GuideAppRoot()%>/guide03_simulator.asp">
          <span class="lv3-no">03</span>
          <span class="lv3-txt">
            <span class="lv3-name">BASE사업자 이해하기</span>
            <span class="lv3-sum">본인·파트너 조건을 퀴즈로 복습한 뒤, 이번 달 BASE사업자 자격 달성 여부를 판정하는 실습 콘텐츠입니다.</span>
            <span class="lv3-meta"><b>실습</b><span class="lv3-meta-sub">챕터 6개 · 조건 판단</span></span>
          </span>
          <span class="lv3-side">
            <span class="lv3-arrow" aria-hidden="true"></span>
          </span>
        </a>
      </li>
      <li>
        <a class="lv3-row entry-nav-card" href="#" data-entry-href="<%=GuideAppRoot()%>/guide04_simulator.asp">
          <span class="lv3-no">04</span>
          <span class="lv3-txt">
            <span class="lv3-name">추천보너스 알아보기<span class="lv3-new">NEW</span></span>
            <span class="lv3-sum">추천보너스의 핵심을 퀴즈로 복습한 뒤, 가상 피라미드에서 멤버별 조건을 직접 선택해 추천포인트를 만들어 보는 실습 콘텐츠입니다.</span>
            <span class="lv3-meta"><b>실습</b><span class="lv3-meta-sub">챕터 7개 · 조건 선택</span></span>
          </span>
          <span class="lv3-side">
            <span class="lv3-arrow" aria-hidden="true"></span>
          </span>
        </a>
      </li>
      <li>
        <a class="lv3-row entry-nav-card" href="#" data-entry-href="<%=GuideAppRoot()%>/guide05_simulator.asp">
          <span class="lv3-no">05</span>
          <span class="lv3-txt">
            <span class="lv3-name">매칭보너스 알아보기<span class="lv3-new">NEW</span></span>
            <span class="lv3-sum">매칭보너스의 핵심을 퀴즈로 복습한 뒤, 0~3대 조직도에서 본인에게 들어올 매칭보너스를 직접 계산해 보는 실습 콘텐츠입니다.</span>
            <span class="lv3-meta"><b>실습</b><span class="lv3-meta-sub">챕터 7개 · 하 · 중 · 상</span></span>
          </span>
          <span class="lv3-side">
            <span class="lv3-arrow" aria-hidden="true"></span>
          </span>
        </a>
      </li>
    </ol>
  </div>
<!--#include file="includes/list_footer.asp"-->
</div>
<!--#include file="includes/list_entry_nav.js.asp"-->
<!--#include file="includes/list_filter_v3.js.asp"-->
</body>
</html>
