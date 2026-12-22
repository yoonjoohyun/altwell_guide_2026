<%@ Language="VBScript" CodePage="65001" %>
<%
	Option Explicit
	Response.CodePage = 65001
	Response.Charset = "utf-8"
	'==========================================================
	' 스마트 오토십 구독 방법 안내
	' - 파일 : smart_autoship_guide.asp / smart_autoship_guide.css / smart_autoship_guide.js
	' - 이미지 : images/autoship/
	' - 사이트 공통 헤더/푸터를 사용할 경우 아래 주석 위치에 include 하세요.
	'==========================================================
%>
<!DOCTYPE html>
<html lang="ko">
<head>
	<meta charset="utf-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title>스마트 오토십 구독 방법 안내 | Altwell</title>
	<link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/static/pretendard.min.css">
	<link rel="stylesheet" href="smart_autoship_guide.css?v=261216">
</head>
<body>
<!-- [공통 헤더 include 위치] -->

<div class="sag-wrap no-js" id="sagWrap">

	<!-- ===== HERO ===== -->
	<section class="gd-hero">
		<div class="gd-hero__shape gd-hero__shape--a" aria-hidden="true"></div>
		<div class="gd-hero__shape gd-hero__shape--b" aria-hidden="true"></div>
		<div class="gd-inner gd-hero__inner">
			<div class="gd-hero__logo">
				<span class="gd-hero__new">New</span>
				<span class="gd-hero__smart">SMART</span>
				<span class="gd-hero__auto">AutoShip</span>
			</div>
			<div class="gd-hero__copy">
				<p class="gd-hero__eyebrow">새로운 정기구독 서비스</p>
				<h1 class="gd-hero__title">스마트 오토십<br><strong>구독 방법 안내</strong></h1>
				<p class="gd-hero__desc">혜택 소개부터 주문·결제까지 한눈에 확인하는 가이드<br><span>(오토십은 BASE사업자의 필수 조건입니다.)</span></p>
			</div>
		</div>
	</section>

	<!-- ===== BENEFITS ===== -->
	<section class="gd-section gd-benefit">
		<div class="gd-inner">
			<h2 class="gd-pill"><span>스마트 오토십 특별 혜택</span></h2>
			<ul class="gd-benefit__list">
				<li class="gd-reveal">
					<i class="gd-ico" aria-hidden="true">
						<svg viewBox="0 0 48 48"><circle cx="24" cy="24" r="17"/><path d="M17 31 31 17"/><circle cx="18.5" cy="18.5" r="2.6"/><circle cx="29.5" cy="29.5" r="2.6"/></svg>
					</i>
					<strong>추가 20% 할인</strong>
					<p>25% 할인된 회원가에서<br>추가 20% 더 할인</p>
				</li>
				<li class="gd-reveal">
					<i class="gd-ico" aria-hidden="true">
						<svg viewBox="0 0 48 48"><rect x="9" y="11" width="30" height="28" rx="4"/><path d="M9 19h30M17 7v8M31 7v8"/><path d="M17 27h4M27 27h4M17 33h4"/></svg>
					</i>
					<strong>3개월분 일괄 결제</strong>
					<p>3개월분 한 번에 결제(할부 가능)<br>&amp; E.P 3개월 분할 지급</p>
				</li>
				<li class="gd-reveal">
					<i class="gd-ico" aria-hidden="true">
						<svg viewBox="0 0 48 48"><path d="M37 20a14 14 0 0 0-25-5"/><path d="M11 9v7h7"/><path d="M11 28a14 14 0 0 0 25 5"/><path d="M37 39v-7h-7"/></svg>
					</i>
					<strong>자동 연장 시스템</strong>
					<p>3회차 완료 후<br>자동 연장</p>
				</li>
				<li class="gd-reveal">
					<i class="gd-ico" aria-hidden="true">
						<svg viewBox="0 0 48 48"><circle cx="20" cy="16" r="7"/><path d="M7 38c1.5-7 6.5-11 13-11 3 0 5.5.8 7.5 2.2"/><circle cx="34" cy="33" r="7"/><path d="M34 29.5v7M31 31h5"/></svg>
					</i>
					<strong>추천인 포인트</strong>
					<p>이용자 1명당 추천인에게<br>매월 1Point 제공</p>
				</li>
				<li class="gd-reveal">
					<i class="gd-ico" aria-hidden="true">
						<svg viewBox="0 0 48 48"><rect x="9" y="19" width="30" height="20" rx="2"/><path d="M7 13h34v6H7zM24 13v26"/><path d="M24 13c-3-6-10-6-10-1 0 2 3 1 10 1zM24 13c3-6 10-6 10-1 0 2-3 1-10 1z"/></svg>
					</i>
					<strong>오토십 전용 혜택</strong>
					<p>오토십 전용 5가지<br>패키지 상품 · 무료배송</p>
				</li>
			</ul>

			<!-- 전용 상품 -->
			<div class="gd-products gd-reveal">
				<h3 class="gd-products__title">스마트 오토십 전용 상품 <small>(3개월분 패키지 / 회원가 대비 20% 할인)</small></h3>
				<div class="gd-table-scroll">
					<table class="gd-table">
						<thead>
							<tr><th scope="col">상품명</th><th scope="col">구분</th><th scope="col">기존 회원가</th><th scope="col">오토십가 (20% 할인)</th><th scope="col">E.P (매월)</th></tr>
						</thead>
						<tbody>
							<tr><td>A 핑크 글로우 루틴</td><td>스킨케어</td><td><del>468,000원</del></td><td><b>374,400원</b></td><td>100,000</td></tr>
							<tr><td>A 프리미엄 타히티 노니 100</td><td>할인팩</td><td><del>597,000원</del></td><td><b>477,600원</b></td><td>100,000</td></tr>
							<tr><td>A 근본</td><td>할인팩</td><td><del>570,000원</del></td><td><b>456,000원</b></td><td>121,600</td></tr>
							<tr><td>A 셀리뮨MX</td><td>할인팩</td><td><del>630,000원</del></td><td><b>504,000원</b></td><td>134,400</td></tr>
							<tr><td>A 바디 밸런스 루틴</td><td>할인팩</td><td><del>540,000원</del></td><td><b>432,000원</b></td><td>115,200</td></tr>
						</tbody>
					</table>
				</div>
				<p class="gd-products__note">※ 상품 구성 및 가격은 2026년 12월 기준이며, 변경될 수 있습니다.</p>
			</div>
		</div>
	</section>

	<!-- ===== STEP NAV ===== -->
	<nav class="gd-stepnav" id="gdStepNav" aria-label="구독 단계 바로가기">
		<div class="gd-inner">
			<ul>
				<li><a href="#sagStep1"><b>01</b>상품 선택</a></li>
				<li><a href="#sagStep2"><b>02</b>주문서 확인</a></li>
				<li><a href="#sagStep3"><b>03</b>배송·추가 정보</a></li>
				<li><a href="#sagStep4"><b>04</b>결제·본인인증</a></li>
				<li><a href="#sagStep5"><b>05</b>약관 동의·결제</a></li>
			</ul>
		</div>
	</nav>

	<!-- ===== STEPS ===== -->
	<section class="gd-section gd-steps">
		<div class="gd-inner">
			<h2 class="gd-pill"><span>스마트 오토십 구독 방법 (STEP-BY-STEP)</span></h2>

			<!-- STEP 01 -->
			<article class="gd-step gd-step--wide gd-reveal" id="sagStep1">
				<div class="gd-step__text">
					<span class="gd-step__num">STEP<b>01</b></span>
					<h3>상품 선택 및 구매하기</h3>
					<p>스마트 오토십 페이지의 <em>[상품리스트(Home)]</em>에서 오토십 전용 상품을 선택한 뒤, 상품 이미지 위의 <em>[바로구매]</em>를 누르거나 상품 상세페이지에서 <em>[구매하기]</em>를 클릭합니다.</p>
					<ul class="gd-tip">
						<li>각 상품별 구매수량은 <b>1개</b>로 제한됩니다.</li>
						<li>여러 상품을 함께 구독하려면 [장바구니]에 담아 한 번에 주문하세요.</li>
					</ul>
				</div>
				<div class="gd-step__media gd-step__media--stack">
					<figure class="gd-shot"><div class="gd-shot__frame"><img src="images/autoship/sa_step01.jpg" alt="스마트 오토십 페이지 · 상품리스트(Home)" width="1919" height="510" loading="lazy"><span class="gd-mark" style="left:13.03%;top:86.27%;width:14.7%;height:13.33%"><em>상품리스트</em></span></div><figcaption>스마트 오토십 페이지 · 상품리스트(Home)</figcaption></figure>
					<div class="gd-duo">
						<figure class="gd-shot"><div class="gd-shot__frame"><img src="images/autoship/sa_step02.jpg" alt="상품 목록에서 장바구니 / 바로구매" width="1425" height="640" loading="lazy"><span class="gd-mark" style="left:41.96%;top:22.66%;width:15.02%;height:16.72%"><em>장바구니 / 바로구매</em></span></div><figcaption>① 상품 목록에서 장바구니 / 바로구매</figcaption></figure>
						<figure class="gd-shot"><div class="gd-shot__frame"><img src="images/autoship/sa_step03.jpg" alt="상품 상세페이지에서 구매하기" width="1340" height="795" loading="lazy"><span class="gd-mark" style="left:55.07%;top:90.06%;width:40.9%;height:8.55%"><em>구매하기</em></span></div><figcaption>② 상품 상세페이지에서 구매하기</figcaption></figure>
					</div>
				</div>
			</article>

			<!-- STEP 02 -->
			<article class="gd-step gd-reveal" id="sagStep2">
				<div class="gd-step__text">
					<span class="gd-step__num">STEP<b>02</b></span>
					<h3>주문서 작성 및 금액 확인</h3>
					<p>스마트 오토십 주문하기 화면에서 선택한 <em>상품 · 수량 · E.P</em>와 <em>총 결제금액</em>을 확인합니다.</p>
					<ul class="gd-tip">
						<li>오토십 상품은 <b>배송비 무료</b>입니다.</li>
					</ul>
				</div>
				<div class="gd-step__media">
					<figure class="gd-shot"><div class="gd-shot__frame"><img src="images/autoship/sa_step04.jpg" alt="주문서 작성 및 결제금액" width="1425" height="700" loading="lazy"><span class="gd-mark" style="left:0.7%;top:22.14%;width:98.39%;height:39.0%"><em>① 주문 상품 확인</em></span><span class="gd-mark" style="left:72.28%;top:82.14%;width:10.53%;height:11.43%"><em>② 총 결제금액</em></span></div><figcaption>주문서 작성 및 결제금액</figcaption></figure>
				</div>
			</article>

			<!-- STEP 03 -->
			<article class="gd-step gd-reveal" id="sagStep3">
				<div class="gd-step__text">
					<span class="gd-step__num">STEP<b>03</b></span>
					<h3>배송 정보 &amp; 추가 정보 입력</h3>
					<p><em>상품인수자(계약자) · 연락처 · 배송 주소</em>를 입력하고, 주문완료 문자 수신번호 및 수신 동의 등 추가 정보를 입력합니다.</p>
					<ul class="gd-tip">
						<li>[과거 배송지 목록]에서 이전 배송지를 불러올 수 있습니다.</li>
					</ul>
				</div>
				<div class="gd-step__media gd-step__media--stack">
					<figure class="gd-shot"><div class="gd-shot__frame"><img src="images/autoship/sa_step05.jpg" alt="배송정보 입력" width="1425" height="410" loading="lazy"><span class="gd-mark" style="left:12.28%;top:14.63%;width:54.39%;height:81.71%"><em>배송정보 입력</em></span></div><figcaption>배송정보 입력</figcaption></figure>
					<figure class="gd-shot"><div class="gd-shot__frame"><img src="images/autoship/sa_step06.jpg" alt="추가 정보 입력" width="1425" height="400" loading="lazy"><span class="gd-mark" style="left:44.21%;top:15.5%;width:15.79%;height:8.25%"><em>수신 동의</em></span></div><figcaption>추가 정보 입력</figcaption></figure>
				</div>
			</article>

			<!-- STEP 04 -->
			<article class="gd-step gd-step--wide gd-reveal" id="sagStep4">
				<div class="gd-step__text">
					<span class="gd-step__num">STEP<b>04</b></span>
					<h3>결제 정보 입력 &amp; 본인인증</h3>
					<p><em>카드번호 · 할부개월 · 유효기간 · 카드 비밀번호(앞 2자리) · 생년월일</em>을 입력하고, 매월 <em>결제 희망일(5 / 15 / 20 / 25일)</em>을 선택한 후 <em>[본인인증하기]</em>를 진행합니다.</p>
					<ul class="gd-tip">
						<li>결제 희망일은 <b>다음 달 결제부터</b> 적용되며, 공휴일인 경우 이후 1영업일에 결제됩니다.</li>
						<li>상품 인수자와 카드 소유주의 명의가 동일해야 합니다.</li>
						<li>카드 비밀번호는 첫 결제에만 이용되며 저장되지 않습니다.</li>
						<li>무이자 할부는 개인 카드사에 문의해 주세요. 다음 결제일에도 동일한 할부로 결제됩니다.</li>
					</ul>
				</div>
				<div class="gd-step__media">
					<figure class="gd-shot"><div class="gd-shot__frame"><img src="images/autoship/sa_step07.jpg" alt="결제 정보 입력 및 본인인증" width="1425" height="675" loading="lazy"><span class="gd-mark" style="left:12.28%;top:16.3%;width:41.75%;height:8.59%"><em>① 카드정보</em></span><span class="gd-mark" style="left:12.63%;top:69.63%;width:61.4%;height:5.93%"><em>② 결제 희망일</em></span><span class="gd-mark" style="left:12.21%;top:80.0%;width:20.77%;height:8.44%"><em>③ 본인인증</em></span></div><figcaption>결제 정보 입력 및 본인인증</figcaption></figure>
				</div>
			</article>

			<!-- STEP 05 -->
			<article class="gd-step gd-reveal" id="sagStep5">
				<div class="gd-step__text">
					<span class="gd-step__num">STEP<b>05</b></span>
					<h3>약관 동의 및 최종 결제</h3>
					<p><em>오토십 계약사항</em> 및 <em>개인정보 수집·이용</em>에 동의 체크한 후 <em>[결제하기]</em>를 눌러 구독을 완료합니다.</p>
				</div>
				<div class="gd-step__media">
					<figure class="gd-shot"><div class="gd-shot__frame"><img src="images/autoship/sa_step08.jpg" alt="약관 동의 및 결제하기" width="1425" height="400" loading="lazy"><span class="gd-mark" style="left:0.56%;top:15.0%;width:51.37%;height:45.0%"><em>① 약관 동의</em></span><span class="gd-mark" style="left:50.39%;top:81.5%;width:18.67%;height:16.5%"><em>② 결제하기</em></span></div><figcaption>약관 동의 및 결제하기</figcaption></figure>
				</div>
			</article>

			<div class="gd-done gd-reveal">
				<span class="gd-done__ico" aria-hidden="true"><svg viewBox="0 0 48 48"><path d="m14 25 7 7 14-15"/></svg></span>
				<p><b>구독 완료!</b> 주문 내역과 결제·배송지 변경은 [주문정보], [정보변경(결제/배송지)] 탭에서 확인하세요.</p>
			</div>
		</div>
	</section>

	<!-- ===== NOTICE ===== -->
	<section class="gd-section gd-notice">
		<div class="gd-inner">
			<div class="gd-notice__box gd-reveal">
				<h2>꼭 확인하세요</h2>
				<ol>
					<li>스마트 오토십은 <b>3회차 완료 후 자동 연장</b>됩니다.</li>
					<li>3개월분 상품이 한 번에 결제(할부 가능)되며, E.P는 3개월에 걸쳐 분할 지급됩니다.</li>
					<li>각 상품별 구매수량은 <b>1개</b>로 제한됩니다.</li>
					<li>25% 할인된 회원가에서 추가로 20% 더 할인됩니다.</li>
					<li>오토십 이용자 1명당 추천인에게 추천 포인트 1Point가 매월 제공됩니다.</li>
					<li>오토십은 BASE사업자의 필수 조건입니다.</li>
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
<script src="smart_autoship_guide.js?v=261216"></script>
</body>
</html>
