<script>
/* 리스트 V3 — 검색 + 번호순/최신순 정렬
   최신순: 번호가 큰(나중에 추가된) 콘텐츠가 위로. li 에 data-date="YYYY-MM-DD" 가 있으면 날짜를 우선한다. */
(function(){
  var list = document.querySelector('.lv3-list');
  var input = document.getElementById('lv3-q');
  var clearBtn = document.getElementById('lv3-q-clear');
  var countEl = document.getElementById('lv3-count');
  var btns = document.querySelectorAll('.lv3-sortbtn');
  var state = { sort: 'no', q: '' };
  var items = [];
  var empty;
  var i;

  if(!list || !input) return;

  function norm(s){ return String(s || '').toLowerCase().replace(/\s+/g, ''); }
  function txt(li, sel){ var e = li.querySelector(sel); return e ? e.textContent : ''; }

  for(i = 0; i < list.children.length; i++){
    (function(li, idx){
      items.push({
        el: li,
        idx: idx,
        no: parseInt(txt(li, '.lv3-no'), 10) || (idx + 1),
        date: li.getAttribute('data-date') || '',
        text: norm(txt(li, '.lv3-name') + ' ' + txt(li, '.lv3-sum') + ' ' + txt(li, '.lv3-meta'))
      });
    })(list.children[i], i);
  }

  empty = document.createElement('li');
  empty.className = 'lv3-empty';
  empty.hidden = true;
  empty.innerHTML = '<b>검색 결과가 없습니다</b><span>다른 검색어로 다시 찾아보세요.</span><button type="button" class="lv3-empty-clear">검색어 지우기</button>';
  empty.querySelector('.lv3-empty-clear').addEventListener('click', function(){ input.value = ''; state.q = ''; apply(); input.focus(); });

  function cmp(a, b){
    if(state.sort === 'new'){
      if(a.date && b.date && a.date !== b.date) return a.date < b.date ? 1 : -1;
      return b.no - a.no;
    }
    return a.no - b.no;
  }

  function apply(){
    var q = norm(state.q);
    var shown = 0;
    var arr = items.slice().sort(cmp);
    var k;
    for(k = 0; k < arr.length; k++){
      list.appendChild(arr[k].el);
      arr[k].el.hidden = !!q && arr[k].text.indexOf(q) < 0;
      if(!arr[k].el.hidden) shown++;
    }
    list.appendChild(empty);
    empty.hidden = shown > 0;
    clearBtn.hidden = !state.q;
    if(state.q && shown > 0){
      countEl.textContent = '결과 ' + shown + '개';
      countEl.hidden = false;
    } else {
      countEl.hidden = true;
    }
  }

  input.addEventListener('input', function(){ state.q = input.value; apply(); });
  input.addEventListener('keydown', function(e){
    if(e.key === 'Escape' && input.value){ input.value = ''; state.q = ''; apply(); }
  });
  clearBtn.addEventListener('click', function(){ input.value = ''; state.q = ''; apply(); input.focus(); });

  for(i = 0; i < btns.length; i++){
    btns[i].addEventListener('click', function(){
      var j;
      state.sort = this.getAttribute('data-sort');
      for(j = 0; j < btns.length; j++){
        btns[j].classList.toggle('on', btns[j] === this);
        btns[j].setAttribute('aria-pressed', btns[j] === this ? 'true' : 'false');
      }
      apply();
    });
  }

  apply();
})();
</script>
