<%@ Language=VBScript CodePage=65001 %>
<!--#include file="includes/asp_utf8.asp"-->
<html lang="ko">
<head>
<meta charset="utf-8"/>
<meta name="viewport" content="width=device-width,initial-scale=1.0"/>
<title>가이드 영상 - ALTWELL SMART GUIDE</title>
<!--#include file="includes/fonts.asp"-->
<!--#include file="includes/main_css.asp"-->
<link rel="stylesheet" href="_css/list_v2.css?v=20261215lv2g"/>
<link rel="stylesheet" href="_css/page_loading.css?v=20261023load7"/>
</head>
<body class="d2 page-list lv2-page">
<%
NavSubTitle = "가이드 영상"
NavShowMypage = True
%>
<!--#include file="includes/site_nav.asp"-->
<div class="list-page" id="guide-page">
  <div class="list-wrap">
    <div class="lv2-head">
      <div class="lv2-eyebrow">WATCH</div>
      <div class="lp-title">보면서 배우기</div>
      <div class="lp-desc">앨트웰의 성공적인 비즈니스를 위해 필요한 모든 것들을 영상을 통해 알아보세요.</div>
    </div>
    <nav class="lv2-tabs" data-cat="guide" aria-label="콘텐츠 구분">
      <a class="lv2-tab on" href="<%=GuideAppRoot()%>/guide_v2.asp" aria-current="page">가이드 영상</a>
      <a class="lv2-tab" href="<%=GuideAppRoot()%>/sim_v2.asp">실습 콘텐츠</a>
    </nav>
    <div class="lv2-panel">
    <div class="lv2-body">
      <div class="lv2-grid" id="lv2-cards">
        <a class="lv2-card entry-nav-card" href="#" data-entry-href="<%=GuideAppRoot()%>/guide01_smartguide.asp?from=guide">
          <span class="lv2-no">01.</span>
          <div class="lv2-main">
            <div class="lv2-title">스마트 오토십 알아보기</div>
            <div class="lv2-desc">3개월 단위 정기 구독 서비스의 혜택과 이용 방법 및 활용도에 대해 알아보세요.</div>
            <div class="lv2-foot">
              <span class="lv2-meta"><svg class="lv2-ic" viewBox="0 0 24 24" aria-hidden="true"><path d="M8 5.5v13l11-6.5z" fill="currentColor"/></svg>4분 37초</span>
              
              <span class="lv2-go" aria-hidden="true"><i></i></span>
            </div>
          </div>
        </a>
        <a class="lv2-card entry-nav-card" href="#" data-entry-href="<%=GuideAppRoot()%>/guide02_smartguide.asp?from=guide">
          <span class="lv2-no">02.</span>
          <div class="lv2-main">
            <div class="lv2-title">스타트팩 알아보기</div>
            <div class="lv2-desc">앨트웰 신규 회원 전용 특별 할인 패키지 '누벨마리', '시그니처' 스타트팩의 혜택에 대해 알아보세요.</div>
            <div class="lv2-foot">
              <span class="lv2-meta"><svg class="lv2-ic" viewBox="0 0 24 24" aria-hidden="true"><path d="M8 5.5v13l11-6.5z" fill="currentColor"/></svg>4분 40초</span>
              
              <span class="lv2-go" aria-hidden="true"><i></i></span>
            </div>
          </div>
        </a>
        <a class="lv2-card entry-nav-card" href="#" data-entry-href="<%=GuideAppRoot()%>/guide03_smartguide.asp?from=guide">
          <span class="lv2-no">03.</span>
          <div class="lv2-main">
            <div class="lv2-title">BASE사업자 이해하기</div>
            <div class="lv2-desc">권리 소득이 시작되는 첫 번째 전환점, BASE사업자 조건과 비즈니스 활용 방법에 대해 알아보세요.</div>
            <div class="lv2-foot">
              <span class="lv2-meta"><svg class="lv2-ic" viewBox="0 0 24 24" aria-hidden="true"><path d="M8 5.5v13l11-6.5z" fill="currentColor"/></svg>5분 28초</span>
              
              <span class="lv2-go" aria-hidden="true"><i></i></span>
            </div>
          </div>
        </a>
        <a class="lv2-card entry-nav-card" href="#" data-entry-href="<%=GuideAppRoot()%>/guide04_smartguide.asp?from=guide">
          <span class="lv2-no">04.</span>
          <div class="lv2-main">
            <div class="lv2-title">추천보너스 알아보기</div>
            <div class="lv2-desc">BASE사업자의 직접 추천 활동에 대한 보상, 오토십·스타트팩 추천포인트의 기본 구조를 알아보세요.</div>
            <div class="lv2-foot">
              <span class="lv2-meta"><svg class="lv2-ic" viewBox="0 0 24 24" aria-hidden="true"><path d="M8 5.5v13l11-6.5z" fill="currentColor"/></svg>약 4분</span>
              
              <span class="lv2-go" aria-hidden="true"><i></i></span>
            </div>
          </div>
        </a>
        <a class="lv2-card entry-nav-card" href="#" data-entry-href="<%=GuideAppRoot()%>/guide05_smartguide.asp?from=guide">
          <span class="lv2-no">05.</span>
          <div class="lv2-main">
            <div class="lv2-title">매칭보너스 알아보기</div>
            <div class="lv2-desc">Base 사업자의 추천 회원 실적을 기반으로 지급되는 매칭보너스의 기본 구조를 알아보세요.</div>
            <div class="lv2-foot">
              <span class="lv2-meta"><svg class="lv2-ic" viewBox="0 0 24 24" aria-hidden="true"><path d="M8 5.5v13l11-6.5z" fill="currentColor"/></svg>4분 42초</span>
              
              <span class="lv2-go" aria-hidden="true"><i></i></span>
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
