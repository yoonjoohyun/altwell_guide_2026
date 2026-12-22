<%@ Language="VBScript" CodePage="65001" %>
<%
	Option Explicit
	Response.CodePage = 65001
	Response.Charset = "utf-8"
	'==========================================================
	' 승급점프 스타트팩 구매 방법 안내
	' - 파일 : startpack_guide.asp / startpack_guide.css / startpack_guide.js
	' - 이미지 : images/startpack/
	' - 사이트 공통 헤더/푸터를 사용할 경우 아래 주석 위치에 include 하세요.
	'==========================================================
%>
<!DOCTYPE html>
<html lang="ko">
<head>
	<meta charset="utf-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title>승급점프 스타트팩 구매 방법 안내 | Altwell</title>
	<link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/static/pretendard.min.css">
	<link rel="stylesheet" href="startpack_guide.css?v=261216">
</head>
<body>
<!-- [공통 헤더 include 위치] -->

<div class="spg-wrap no-js" id="spgWrap">

	<!-- ===== HERO ===== -->
	<section class="gd-hero">
		<div class="gd-hero__pattern" aria-hidden="true"></div>
		<div class="gd-inner gd-hero__inner">
			<div class="gd-hero__copy">
				<span class="gd-hero__tag">Success Plan</span>
				<p class="gd-hero__eyebrow">앨트웰 성공 필수 전략</p>
				<h1 class="gd-hero__title">승급점프 <strong>스타트팩</strong><br>구매 방법 안내</h1>
				<p class="gd-hero__desc">가입 3개월 이내 신규 디슈머를 위한 특별 혜택!<br>상품 선택부터 주문·결제까지 한눈에 확인하세요.</p>
			</div>
			<div class="gd-hero__badge" aria-hidden="true">
				<div class="gd-seal">
					<span class="gd-seal__top">★ ★ ★</span>
					<span class="gd-seal__main">승급</span>
					<span class="gd-seal__sub">LEVEL UP</span>
					<span class="gd-seal__top">★ ★ ★ ★ ★</span>
				</div>
			</div>
		</div>
	</section>

	<!-- ===== BENEFITS ===== -->
	<section class="gd-section gd-benefit">
		<div class="gd-inner">
			<h2 class="gd-pill"><span>스타트팩 특별 혜택</span></h2>
			<ul class="gd-benefit__list">
				<li class="gd-reveal">
					<i class="gd-ico" aria-hidden="true">
						<svg viewBox="0 0 48 48"><circle cx="24" cy="24" r="17"/><path d="M17 31 31 17"/><circle cx="18.5" cy="18.5" r="2.6"/><circle cx="29.5" cy="29.5" r="2.6"/></svg>
					</i>
					<strong>50% 할인가</strong>
					<p>회원가에서 50% 할인된<br>특별가로 구매</p>
				</li>
				<li class="gd-reveal">
					<i class="gd-ico" aria-hidden="true">
						<svg viewBox="0 0 48 48"><path d="M24 36V12"/><path d="m14 22 10-10 10 10"/><path d="M12 38h24"/></svg>
					</i>
					<strong>50만 승급 E.P</strong>
					<p>스타트팩 구매 시<br>승급 E.P 500,000 지급</p>
				</li>
				<li class="gd-reveal">
					<i class="gd-ico" aria-hidden="true">
						<svg viewBox="0 0 48 48"><rect x="9" y="14" width="30" height="22" rx="3"/><path d="M9 21h30"/><path d="M15 29h7"/></svg>
					</i>
					<strong>수당 E.P 별도 적립</strong>
					<p>누벨마리 300,000<br>시그니처 322,000</p>
				</li>
				<li class="gd-reveal">
					<i class="gd-ico" aria-hidden="true">
						<svg viewBox="0 0 48 48"><circle cx="24" cy="17" r="7"/><path d="M11 38c1.5-7 6.5-11 13-11s11.5 4 13 11"/><path d="M35 9v8M31 13h8"/></svg>
					</i>
					<strong>신규 디슈머 전용</strong>
					<p>가입 후 3개월 이내<br>각 팩당 1회 구매 가능</p>
				</li>
			</ul>

			<!-- 상품 요약 -->
			<div class="gd-packs">
				<article class="gd-pack gd-pack--green gd-reveal">
					<div class="gd-pack__head">
						<span class="gd-pack__label">NOUVELLE MARIEE</span>
						<h3>누벨마리 스타트팩 <small>(5개 제품 선택)</small></h3>
						<span class="gd-pack__type">옵션 선택형 · 구성/사이즈 직접 선택</span>
					</div>
					<dl class="gd-pack__price">
						<div><dt>회원가</dt><dd><del>1,193,800원</del> <b>597,000원</b></dd></div>
						<div><dt>승급 E.P</dt><dd>500,000</dd></div>
						<div><dt>수당 E.P</dt><dd>300,000</dd></div>
					</dl>
				</article>
				<article class="gd-pack gd-pack--purple gd-reveal">
					<div class="gd-pack__head">
						<span class="gd-pack__label">SIGNATURE</span>
						<h3>시그니처 스타트팩</h3>
						<span class="gd-pack__type">세트 상품 · 일반 상품과 동일하게 구매</span>
					</div>
					<dl class="gd-pack__price">
						<div><dt>회원가</dt><dd><del>1,289,000원</del> <b>644,000원</b></dd></div>
						<div><dt>승급 E.P</dt><dd>500,000</dd></div>
						<div><dt>수당 E.P</dt><dd>322,000</dd></div>
					</dl>
				</article>
			</div>
		</div>
	</section>

	<!-- ===== STEP NAV ===== -->
	<nav class="gd-stepnav" id="gdStepNav" aria-label="구매 단계 바로가기">
		<div class="gd-inner">
			<ul>
				<li><a href="#spgStep1"><b>01</b>페이지 접속</a></li>
				<li><a href="#spgStep2"><b>02</b>스타트팩 선택</a></li>
				<li class="gd-nav-nouvelle"><a href="#spgStep3"><b>03</b>옵션 선택<i>누벨마리</i></a></li>
				<li><a href="#spgStep4"><b>04</b>장바구니 확인</a></li>
				<li><a href="#spgStep5"><b>05</b>주문서 작성</a></li>
				<li><a href="#spgStep6"><b>06</b>결제·약관 동의</a></li>
			</ul>
		</div>
	</nav>

	<!-- ===== STEPS ===== -->
	<section class="gd-section gd-steps">
		<div class="gd-inner">
			<h2 class="gd-pill"><span>스타트팩 구매 방법 (STEP-BY-STEP)</span></h2>

			<!-- 구매 경로 선택 -->
			<div class="gd-route gd-reveal" id="gdRoute">
				<p class="gd-route__q">구매하실 스타트팩을 선택해 보세요</p>
				<div class="gd-route__tabs" role="tablist" aria-label="스타트팩 종류">
					<button type="button" class="gd-route__btn gd-route__btn--nouvelle is-active" role="tab" aria-selected="true" data-route="nouvelle">
						<span class="gd-route__name">누벨마리 스타트팩</span>
						<span class="gd-route__desc">옵션(구성·사이즈) 선택이 필요해요</span>
					</button>
					<button type="button" class="gd-route__btn gd-route__btn--signature" role="tab" aria-selected="false" data-route="signature">
						<span class="gd-route__name">시그니처 스타트팩</span>
						<span class="gd-route__desc">세트 상품이라 일반 상품처럼 바로 구매해요</span>
					</button>
				</div>
				<ol class="gd-route__flow">
					<li><b>01</b>페이지 접속</li>
					<li><b>02</b>상품 선택</li>
					<li class="gd-flow-opt"><b>03</b>옵션 선택<em class="gd-flow-skip">건너뜀</em></li>
					<li><b>04</b>장바구니</li>
					<li><b>05</b>주문서 작성</li>
					<li><b>06</b>결제</li>
				</ol>
			</div>

			<!-- STEP 01 -->
			<article class="gd-step gd-reveal" id="spgStep1">
				<div class="gd-step__text">
					<span class="gd-step__num">STEP<b>01</b></span>
					<h3>스타트팩 페이지 접속</h3>
					<p>사이트 상단의 <em>[승급점프 스타트팩]</em> 버튼을 클릭해 스타트팩 페이지로 이동합니다.</p>
					<ul class="gd-tip">
						<li>로그인 후 이용 가능합니다.</li>
						<li>스타트팩은 <b>앨트웰 온라인 쇼핑몰</b>에서만 구매할 수 있습니다.</li>
					</ul>
				</div>
				<div class="gd-step__media">
					<figure class="gd-shot"><div class="gd-shot__frame"><img src="images/startpack/sp_step01.jpg" alt="사이트 상단 승급점프 스타트팩 버튼" width="1919" height="580" loading="lazy"><span class="gd-mark gd-mark--below" style="left:36.79%;top:3.45%;width:5.0%;height:9.31%"><em>클릭</em></span></div><figcaption>사이트 상단 승급점프 스타트팩 버튼</figcaption></figure>
				</div>
			</article>

			<!-- STEP 02 -->
			<article class="gd-step gd-reveal" id="spgStep2">
				<div class="gd-step__text">
					<span class="gd-step__num">STEP<b>02</b></span>
					<h3>스타트팩 상품 선택</h3>
					<p>스타트팩 상품 목록에서 구매하실 스타트팩을 선택합니다. <b>상품에 따라 다음 단계가 달라집니다.</b></p>
					<div class="gd-branch">
						<div class="gd-branch__item gd-branch__item--nouvelle">
							<strong>누벨마리 스타트팩</strong>
							<p>구성 선택 화면으로 이동합니다.</p>
							<span class="gd-branch__go">STEP 03 옵션 선택으로</span>
						</div>
						<div class="gd-branch__item gd-branch__item--signature">
							<strong>시그니처 스타트팩</strong>
							<p>일반 상품과 같이 [장바구니] 또는 [구매하기]를 누릅니다.</p>
							<span class="gd-branch__go">STEP 04 장바구니로</span>
						</div>
					</div>
					<ul class="gd-tip">
						<li>각 스타트팩은 <b>1세트</b>로 구매수량이 제한됩니다.</li>
					</ul>
				</div>
				<div class="gd-step__media">
					<figure class="gd-shot"><div class="gd-shot__frame"><img src="images/startpack/sp_step02.jpg" alt="스타트팩 상품 목록" width="720" height="590" loading="lazy"><span class="gd-mark gd-mark--inside" style="left:1.11%;top:7.12%;width:96.67%;height:81.36%"><em>스타트팩 선택</em></span></div><figcaption>스타트팩 상품 목록</figcaption></figure>
				</div>
			</article>

			<!-- STEP 03 -->
			<article class="gd-step gd-step--wide gd-step--nouvelle gd-reveal" id="spgStep3">
				<div class="gd-step__band">누벨마리 스타트팩 전용 단계</div>
				<div class="gd-skip">
					<p><b>시그니처 스타트팩은 이 단계가 없습니다.</b><br>세트 상품이므로 옵션 선택 없이 바로 장바구니로 이동합니다.</p>
					<a href="#spgStep4" class="gd-skip__btn">STEP 04 장바구니로 이동</a>
				</div>
				<div class="gd-step__text">
					<span class="gd-step__num">STEP<b>03</b></span>
					<h3>옵션 선택 : 구성 제품 및 사이즈</h3>
					<p>단계별로 제품의 <em>[+]</em> 버튼을 눌러 수량을 선택한 뒤, 제품별 <em>사이즈</em>를 선택합니다. 선택이 완료된 제품은 <b>초록색 체크</b>로 표시됩니다.</p>
					<div class="gd-rule">
						<strong>누벨마리 스타트팩 구성 (총 5개)</strong>
						<ol>
							<li><span>STEP 1</span>블랙 브라(R) / 레드 브라(R) 중 <b>1개</b></li>
							<li><span>STEP 2</span>블랙 / 레드 소프트거들(R) 중 <b>2개</b> (교차 가능)</li>
							<li><span>STEP 3</span>블랙 / 레드 바디슈츠(R) 중 <b>1개</b></li>
							<li><span>STEP 4</span>케미아 바디슈츠 로즈 / 플로럴 중 <b>1개</b></li>
						</ol>
					</div>
				</div>
				<div class="gd-step__media gd-step__media--duo">
					<figure class="gd-shot"><div class="gd-shot__frame"><img src="images/startpack/sp_step03.jpg" alt="수량 선택" width="1175" height="595" loading="lazy"><span class="gd-mark" style="left:28.43%;top:54.29%;width:9.36%;height:6.22%"><em>① 수량 +</em></span><span class="gd-mark" style="left:0.85%;top:10.08%;width:36.77%;height:20.17%"><em>② 구성 안내</em></span></div><figcaption>① 수량 선택</figcaption></figure>
					<figure class="gd-shot"><div class="gd-shot__frame"><img src="images/startpack/sp_step04.jpg" alt="사이즈 선택" width="1170" height="570" loading="lazy"><span class="gd-mark" style="left:15.98%;top:32.46%;width:39.49%;height:8.77%"><em>사이즈 선택</em></span></div><figcaption>② 사이즈 선택</figcaption></figure>
				</div>
			</article>

			<!-- STEP 03-2 -->
			<article class="gd-step gd-step--sub gd-step--nouvelle gd-reveal">
				<div class="gd-step__band">누벨마리 스타트팩 전용 단계</div>
				<div class="gd-step__text">
					<span class="gd-step__num gd-step__num--sub">STEP<b>03-2</b></span>
					<h3>[구매하기] 클릭</h3>
					<p>하단 바에서 <em>5 / 5 아이템</em> 선택 완료를 확인하면 <em>[구매하기]</em> 버튼이 활성화됩니다.</p>
					<ul class="gd-tip">
						<li>모든 사이즈를 선택하지 않으면 버튼이 활성화되지 않습니다.</li>
					</ul>
				</div>
				<div class="gd-step__media">
					<figure class="gd-shot"><div class="gd-shot__frame"><img src="images/startpack/sp_step05.jpg" alt="하단 구매하기 버튼" width="900" height="170" loading="lazy"><span class="gd-mark" style="left:3.78%;top:66.47%;width:92.67%;height:29.41%"><em>구매하기</em></span></div><figcaption>하단 구매하기 버튼</figcaption></figure>
				</div>
			</article>

			<!-- STEP 04 -->
			<article class="gd-step gd-reveal" id="spgStep4">
				<div class="gd-step__text">
					<span class="gd-step__num">STEP<b>04</b></span>
					<h3>장바구니 확인 및 주문</h3>
					<p>장바구니에 담긴 구성 상품과 <em>총 E.P 합계 · 총 결제금액</em>을 확인한 뒤 <em>[전체주문]</em> 또는 <em>[MCPAY&amp;이지체크주문]</em>을 클릭합니다.</p>
					<ul class="gd-tip">
						<li><b>여기부터는 두 스타트팩 모두 같은 방법</b>으로 진행됩니다.</li>
					</ul>
				</div>
				<div class="gd-step__media">
					<figure class="gd-shot"><div class="gd-shot__frame"><img src="images/startpack/sp_step06.jpg" alt="장바구니 결제금액 및 주문 버튼" width="1425" height="430" loading="lazy"><span class="gd-mark" style="left:29.47%;top:36.05%;width:40.7%;height:23.26%"><em>① 금액 확인</em></span><span class="gd-mark" style="left:42.67%;top:81.16%;width:29.75%;height:16.74%"><em>② 주문하기</em></span></div><figcaption>장바구니 결제금액 및 주문 버튼</figcaption></figure>
				</div>
			</article>

			<!-- STEP 05 -->
			<article class="gd-step gd-step--wide gd-reveal" id="spgStep5">
				<div class="gd-step__text">
					<span class="gd-step__num">STEP<b>05</b></span>
					<h3>주문서 작성 및 배송 정보 입력</h3>
					<p>주문서에서 <em>결제금액</em>을 확인하고, 필요 시 가용 포인트를 사용합니다. 이어서 <em>상품인수자 · 연락처 · 배송 주소</em>와 추가 정보(주문완료 문자 수신 동의 등)를 입력합니다.</p>
					<ul class="gd-tip">
						<li>[과거 배송지 목록]에서 이전 배송지를 불러올 수 있습니다.</li>
					</ul>
				</div>
				<div class="gd-step__media gd-step__media--stack">
					<figure class="gd-shot"><div class="gd-shot__frame"><img src="images/startpack/sp_step07.jpg" alt="결제금액 확인 및 포인트 사용" width="1425" height="360" loading="lazy"><span class="gd-mark" style="left:16.84%;top:24.44%;width:65.96%;height:24.17%"><em>① 결제금액 확인</em></span><span class="gd-mark" style="left:18.25%;top:56.94%;width:63.44%;height:35.28%"><em>② 포인트 사용</em></span></div><figcaption>결제금액 확인 및 포인트 사용</figcaption></figure>
					<figure class="gd-shot"><div class="gd-shot__frame"><img src="images/startpack/sp_step08.jpg" alt="배송정보 입력" width="1425" height="390" loading="lazy"><span class="gd-mark" style="left:12.28%;top:14.1%;width:54.39%;height:82.05%"><em>배송정보 입력</em></span></div><figcaption>배송정보 입력</figcaption></figure>
					<figure class="gd-shot"><div class="gd-shot__frame"><img src="images/startpack/sp_step09.jpg" alt="추가 정보 입력" width="1425" height="425" loading="lazy"><span class="gd-mark" style="left:12.28%;top:12.24%;width:48.07%;height:13.65%"><em>수신 동의</em></span></div><figcaption>추가 정보 입력</figcaption></figure>
				</div>
			</article>

			<!-- STEP 06 -->
			<article class="gd-step gd-step--wide gd-reveal" id="spgStep6">
				<div class="gd-step__text">
					<span class="gd-step__num">STEP<b>06</b></span>
					<h3>결제수단 선택 및 약관 동의</h3>
					<p><em>간편결제</em>(앨트페이·SMS·ARS) 또는 <em>일반결제</em>(ISP·안심클릭·실시간계좌이체·디슈머 전용계좌) 중 결제수단을 선택하고, 도매주문계약내용 및 개인정보 활용에 동의한 후 결제를 완료합니다.</p>
					<ul class="gd-tip">
						<li>카드사별 무이자 할부 조건은 주문서 화면에서 확인하세요.</li>
					</ul>
				</div>
				<div class="gd-step__media gd-step__media--stack">
					<figure class="gd-shot"><div class="gd-shot__frame"><img src="images/startpack/sp_step10.jpg" alt="결제수단 선택" width="1425" height="245" loading="lazy"><span class="gd-mark" style="left:11.93%;top:42.86%;width:40.7%;height:38.78%"><em>결제수단 선택</em></span></div><figcaption>결제수단 선택</figcaption></figure>
					<figure class="gd-shot"><div class="gd-shot__frame"><img src="images/startpack/sp_step11.jpg" alt="약관 동의" width="1425" height="295" loading="lazy"><span class="gd-mark" style="left:0.56%;top:20.34%;width:53.47%;height:59.32%"><em>약관 동의</em></span></div><figcaption>약관 동의</figcaption></figure>
				</div>
			</article>

			<div class="gd-done gd-reveal">
				<span class="gd-done__ico" aria-hidden="true"><svg viewBox="0 0 48 48"><path d="m14 25 7 7 14-15"/></svg></span>
				<p><b>결제 완료!</b> 스타트팩으로 빠른 비즈니스 성장을 시작하세요.</p>
			</div>
		</div>
	</section>

	<!-- ===== NOTICE ===== -->
	<section class="gd-section gd-notice">
		<div class="gd-inner">
			<div class="gd-notice__box gd-reveal">
				<h2>유의 사항</h2>
				<ol>
					<li>스타트팩은 신규 디슈머가 <b>가입 후 3개월 이내</b>에만 구매 가능합니다.</li>
					<li>각 팩당 <b>1회, 1개</b>씩만 구매 가능합니다.</li>
					<li>스타트팩의 반품은 가능하나, 동일한 팩은 재구매하실 수 없습니다.</li>
					<li>반품 시 스타트팩 구성 상품 전체 반품은 필수입니다.</li>
					<li>주문 취소는 당일만 가능합니다.</li>
					<li>스타트팩은 앨트웰 온라인 쇼핑몰에서만 구매 가능합니다. <span>(※ 고객센터, 지사방문 구매는 불가합니다.)</span></li>
				</ol>
			</div>
		</div>
	</section>

	<!-- 이미지 확대 레이어 -->
	<div class="gd-lightbox" id="gdLightbox" aria-hidden="true">
		<button type="button" class="gd-lightbox__close" aria-label="닫기">&times;</button>
		<img src="" alt="">
	</div>

	<button type="button" class="gd-top" id="gdTop" aria-label="맨 위로">TOP</button>
</div>

<!-- [공통 푸터 include 위치] -->
<script src="startpack_guide.js?v=261216"></script>
</body>
</html>
