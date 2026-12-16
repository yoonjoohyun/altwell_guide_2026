<%@ Language=VBScript CodePage=65001 %>
<!--#include file="includes/asp_utf8.asp"-->
<html lang="ko">
<head>
<meta charset="utf-8"/>
<meta name="viewport" content="width=device-width,initial-scale=1.0"/>
<title>로딩 화면 V2 시안 - ALTWELL SMART GUIDE</title>
<!--#include file="includes/fonts.asp"-->
<!--#include file="includes/main_css.asp"-->
<link rel="stylesheet" href="_css/page_loading_v2.css?v=20261216load3"/>
<style>
/* 시안 확인용 화면 — 실제 서비스 페이지에는 포함되지 않는다 */
.ld-demo{min-height:100vh;display:flex;flex-direction:column;align-items:center;justify-content:center;gap:18px;padding:32px 20px;text-align:center;background:#fff;color:#111827}
.ld-demo h1{margin:0;font-size:clamp(26px,3.4vw,34px);font-weight:900;letter-spacing:-.03em}
.ld-demo h1 em{font-style:normal;color:#EE3338}
.ld-demo p{margin:0;font-size:19px;line-height:1.6;color:#6b7280;word-break:keep-all}
.ld-demo button{
  margin-top:10px;height:56px;padding:0 30px;border:0;border-radius:16px;cursor:pointer;font-family:inherit;font-size:19px;font-weight:800;color:#fff;
  background:linear-gradient(148deg,#ff7a7f 0%,#e3212a 100%);box-shadow:0 6px 22px rgba(238,51,56,.32);
}
</style>
</head>
<body class="d2 page-layout">
<div class="ld-demo">
  <h1>로딩 화면 <em>V2</em> 시안</h1>
  <p>흰 바탕 위에 레드 링과 글자로 구성한 로딩 화면입니다.<br/>아래 버튼을 누르면 로딩 화면을 다시 볼 수 있습니다.</p>
  <button type="button" id="ld-replay">로딩 화면 다시 보기</button>
</div>

<div id="page-loading" class="page-loading" role="status" aria-live="polite" aria-busy="true">
  <div class="page-loading__box">
    <div class="page-loading__spinner" aria-hidden="true"></div>
    <p class="page-loading__text">잠시만 기다려주세요<span class="page-loading__dots">...</span></p>
  </div>
</div>

<script>
(function(){
  var el = document.getElementById('page-loading');
  var btn = document.getElementById('ld-replay');
  var timer;
  function hideLater(ms){
    clearTimeout(timer);
    timer = setTimeout(function(){ el.classList.add('is-out'); el.setAttribute('aria-busy', 'false'); }, ms);
  }
  btn.addEventListener('click', function(){
    el.classList.remove('is-out');
    el.setAttribute('aria-busy', 'true');
    hideLater(2500);
  });
  hideLater(2500);
})();
</script>
</body>
</html>
