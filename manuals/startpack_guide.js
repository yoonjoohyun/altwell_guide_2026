/* startpack_guide.js */
(function () {
	'use strict';
	var root = document.getElementById('spgWrap');
	if (!root) return;
	root.classList.remove('no-js');

	/* 1. 스크롤 등장 효과 */
	var reveals = root.querySelectorAll('.gd-reveal');
	if ('IntersectionObserver' in window) {
		var io = new IntersectionObserver(function (entries) {
			entries.forEach(function (e) {
				if (e.isIntersecting) { e.target.classList.add('is-in'); io.unobserve(e.target); }
			});
		}, { threshold: 0.12, rootMargin: '0px 0px -40px 0px' });
		Array.prototype.forEach.call(reveals, function (el) { io.observe(el); });
	} else {
		Array.prototype.forEach.call(reveals, function (el) { el.classList.add('is-in'); });
	}

	/* 2. 단계 바로가기 (부드러운 스크롤 + 현재 단계 표시) */
	var nav = document.getElementById('gdStepNav');
	var links = nav ? nav.querySelectorAll('a[href^="#"]') : [];
	var targets = [];
	Array.prototype.forEach.call(links, function (a) {
		var t = document.getElementById(a.getAttribute('href').slice(1));
		if (!t) return;
		targets.push({ link: a, el: t });
		a.addEventListener('click', function (ev) {
			ev.preventDefault();
			var y = t.getBoundingClientRect().top + window.pageYOffset - (nav.offsetHeight + 16);
			window.scrollTo({ top: y, behavior: 'smooth' });
		});
	});

	function setActive() {
		if (!targets.length) return;
		var line = (nav ? nav.offsetHeight : 0) + window.innerHeight * 0.3;
		var current = null;
		targets.forEach(function (o) { if (o.el.getBoundingClientRect().top <= line) current = o; });
		targets.forEach(function (o) { o.link.classList.toggle('is-active', o === current); });
		if (current && nav) {
			var ul = nav.querySelector('ul');
			var li = current.link.parentNode;
			if (ul.scrollWidth > ul.clientWidth) {
				ul.scrollLeft = li.offsetLeft - (ul.clientWidth - li.offsetWidth) / 2;
			}
		}
	}

	/* 3. TOP 버튼 */
	var topBtn = document.getElementById('gdTop');
	if (topBtn) {
		topBtn.addEventListener('click', function () { window.scrollTo({ top: 0, behavior: 'smooth' }); });
	}

	var ticking = false;
	function onScroll() {
		if (ticking) return;
		ticking = true;
		window.requestAnimationFrame(function () {
			setActive();
			if (topBtn) topBtn.classList.toggle('is-show', window.pageYOffset > 600);
			ticking = false;
		});
	}
	window.addEventListener('scroll', onScroll, { passive: true });
	window.addEventListener('resize', onScroll);
	onScroll();

	/* 4. 스크린샷 클릭 시 크게 보기 */
	var box = document.getElementById('gdLightbox');
	if (box) {
		var boxImg = box.querySelector('img');
		function openBox(src, alt) {
			boxImg.src = src; boxImg.alt = alt || '';
			box.classList.add('is-open'); box.setAttribute('aria-hidden', 'false');
			document.documentElement.style.overflow = 'hidden';
		}
		function closeBox() {
			box.classList.remove('is-open'); box.setAttribute('aria-hidden', 'true');
			document.documentElement.style.overflow = '';
		}
		Array.prototype.forEach.call(root.querySelectorAll('.gd-shot'), function (fig) {
			var img = fig.querySelector('img');
			fig.setAttribute('tabindex', '0');
			fig.setAttribute('role', 'button');
			fig.addEventListener('click', function () { openBox(img.currentSrc || img.src, img.alt); });
			fig.addEventListener('keydown', function (ev) {
				if (ev.key === 'Enter' || ev.key === ' ') { ev.preventDefault(); openBox(img.currentSrc || img.src, img.alt); }
			});
		});
		box.addEventListener('click', closeBox);
		document.addEventListener('keydown', function (ev) { if (ev.key === 'Escape') closeBox(); });
	}
})();

/* 스타트팩 종류 선택 (누벨마리 / 시그니처) */
(function () {
	'use strict';
	var root = document.getElementById('spgWrap');
	var route = document.getElementById('gdRoute');
	if (!root || !route) return;
	var btns = route.querySelectorAll('.gd-route__btn');
	Array.prototype.forEach.call(btns, function (btn) {
		btn.addEventListener('click', function () {
			var isSig = btn.getAttribute('data-route') === 'signature';
			root.classList.toggle('is-signature', isSig);
			Array.prototype.forEach.call(btns, function (b) {
				var on = b === btn;
				b.classList.toggle('is-active', on);
				b.setAttribute('aria-selected', on ? 'true' : 'false');
			});
		});
	});
	/* STEP 04 바로가기 버튼 */
	var skip = root.querySelector('.gd-skip__btn');
	var nav = document.getElementById('gdStepNav');
	if (skip) {
		skip.addEventListener('click', function (ev) {
			var t = document.getElementById('spgStep4');
			if (!t) return;
			ev.preventDefault();
			var y = t.getBoundingClientRect().top + window.pageYOffset - ((nav ? nav.offsetHeight : 0) + 16);
			window.scrollTo({ top: y, behavior: 'smooth' });
		});
	}
})();
