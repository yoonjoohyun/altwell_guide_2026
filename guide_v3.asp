<%@ Language=VBScript CodePage=65001 %>
<!--#include file="includes/asp_utf8.asp"-->
<html lang="ko">
<head>
<meta charset="utf-8"/>
<meta name="viewport" content="width=device-width,initial-scale=1.0"/>
<title>가이드 영상 - ALTWELL SMART GUIDE</title>
<!--#include file="includes/fonts.asp"-->
<!--#include file="includes/main_css.asp"-->
<link rel="stylesheet" href="_css/list_v3.css?v=20261216lv3tool6"/>
<link rel="stylesheet" href="_css/page_loading.css?v=20261023load7"/>
</head>
<body class="d2 page-list lv3-page">
<%
NavSubTitle = "가이드 영상"
NavShowMypage = True
%>
<!--#include file="includes/site_nav.asp"-->
<div class="list-page" id="guide-page">
  <div class="list-wrap">
    <header class="lv3-head">
      <div class="lv3-eyebrow">WATCH</div>
      <h1 class="lv3-title"><em>보면서</em> 배우기</h1>
      <p class="lv3-desc">앨트웰의 성공적인 비즈니스를 위해 필요한 모든 것들을 영상을 통해 알아보세요.</p>
    </header>
    <nav class="lv3-tabs" aria-label="콘텐츠 구분">
      <a class="lv3-tab tab-g on" href="<%=GuideAppRoot()%>/guide_v3.asp" aria-current="page">가이드 영상</a>
      <a class="lv3-tab tab-s" href="<%=GuideAppRoot()%>/sim_v3.asp">실습 콘텐츠</a>
    </nav>
<!--#include file="includes/list_toolbar_v3.asp"-->
    <ol class="lv3-list">
      <li>
        <a class="lv3-row entry-nav-card" href="#" data-entry-href="<%=GuideAppRoot()%>/guide01_smartguide.asp?from=guide">
          <span class="lv3-no">01</span>
          <span class="lv3-txt">
            <span class="lv3-name">스마트 오토십 알아보기</span>
            <span class="lv3-sum">3개월 단위 정기 구독 서비스의 혜택과 이용 방법 및 활용도에 대해 알아보세요.</span>
            <span class="lv3-meta"><b>영상</b><span class="lv3-meta-sub">4분 37초</span></span>
          </span>
          <span class="lv3-side">
            <span class="lv3-arrow" aria-hidden="true"></span>
          </span>
        </a>
      </li>
      <li>
        <a class="lv3-row entry-nav-card" href="#" data-entry-href="<%=GuideAppRoot()%>/guide02_smartguide.asp?from=guide">
          <span class="lv3-no">02</span>
          <span class="lv3-txt">
            <span class="lv3-name">스타트팩 알아보기</span>
            <span class="lv3-sum">앨트웰 신규 회원 전용 특별 할인 패키지 '누벨마리', '시그니처' 스타트팩의 혜택에 대해 알아보세요.</span>
            <span class="lv3-meta"><b>영상</b><span class="lv3-meta-sub">4분 40초</span></span>
          </span>
          <span class="lv3-side">
            <span class="lv3-arrow" aria-hidden="true"></span>
          </span>
        </a>
      </li>
      <li>
        <a class="lv3-row entry-nav-card" href="#" data-entry-href="<%=GuideAppRoot()%>/guide03_smartguide.asp?from=guide">
          <span class="lv3-no">03</span>
          <span class="lv3-txt">
            <span class="lv3-name">BASE사업자 이해하기</span>
            <span class="lv3-sum">권리 소득이 시작되는 첫 번째 전환점, BASE사업자 조건과 비즈니스 활용 방법에 대해 알아보세요.</span>
            <span class="lv3-meta"><b>영상</b><span class="lv3-meta-sub">5분 28초</span></span>
          </span>
          <span class="lv3-side">
            <span class="lv3-arrow" aria-hidden="true"></span>
          </span>
        </a>
      </li>
      <li>
        <a class="lv3-row entry-nav-card" href="#" data-entry-href="<%=GuideAppRoot()%>/guide04_smartguide.asp?from=guide">
          <span class="lv3-no">04</span>
          <span class="lv3-txt">
            <span class="lv3-name">추천보너스 알아보기<span class="lv3-new">NEW</span></span>
            <span class="lv3-sum">BASE사업자의 직접 추천 활동에 대한 보상, 오토십·스타트팩 추천포인트의 기본 구조를 알아보세요.</span>
            <span class="lv3-meta"><b>영상</b><span class="lv3-meta-sub">약 4분</span></span>
          </span>
          <span class="lv3-side">
            <span class="lv3-arrow" aria-hidden="true"></span>
          </span>
        </a>
      </li>
      <li>
        <a class="lv3-row entry-nav-card" href="#" data-entry-href="<%=GuideAppRoot()%>/guide05_smartguide.asp?from=guide">
          <span class="lv3-no">05</span>
          <span class="lv3-txt">
            <span class="lv3-name">매칭보너스 알아보기<span class="lv3-new">NEW</span></span>
            <span class="lv3-sum">Base 사업자의 추천 회원 실적을 기반으로 지급되는 매칭보너스의 기본 구조를 알아보세요.</span>
            <span class="lv3-meta"><b>영상</b><span class="lv3-meta-sub">4분 42초</span></span>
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
