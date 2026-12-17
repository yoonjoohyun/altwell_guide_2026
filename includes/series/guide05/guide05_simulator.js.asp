<script>
/* 가이드05 시뮬레이션 — 앞단: 핵심 퀴즈(씬 모션 재사용), 뒷단: 0~3대 조직도에서 본인에게 들어올 매칭보너스 계산.
   규칙: 본인은 Base 사업자 + SP 이상. 하위 Base 사업자 1명당 5P가 생기고, 사이에 낀 상위가 자기 지위 몫(SP 3P / FC 4P / GC 이상 5P)을 먼저 가져간 뒤
   남은 만큼만 본인이 받는다. 동급·추월 지위 조직 아래는 0P. Base 사업자가 아닌 회원은 산정하지 않는다. */
var Guide05SimLayout = G04Kit.makeLayout();

var G05SIM_RATE = { JP: 0, P: 0, SP: 3, FC: 4, GC: 5, DC: 5, RF: 5 };
var G05SIM_ORDER = { JP: 0, P: 1, SP: 2, FC: 3, GC: 4, DC: 5, RF: 6 };

/* tree node: { rank, base, kids } — 본인(루트)의 지위 rank 로 계산 */
function guide05SimWalk(node, fn, depth, path){
  var i;
  var next;
  depth = depth || 0;
  path = path || [];
  fn(node, depth, path);
  next = path.concat([node]);
  for(i = 0; i < node.kids.length; i++) guide05SimWalk(node.kids[i], fn, depth + 1, next);
}

/* 멤버별 몫(gain) 계산.
   - 동급·추월 지위 멤버와 그 하위는 통째로 제외(0P)
   - Base 사업자가 아닌 회원은 0P
   - 그 외 Base 사업자: min(5, 본인 지위 몫) - 사이에 낀 멤버 중 가장 높은 지위 몫 */
function guide05SimPayout(root){
  var rate = G05SIM_RATE[root.rank] || 0;
  var total = 0;
  var id = 0;
  guide05SimWalk(root, function(node, depth, path){
    var mid = 0;
    var i;
    var gain = 0;
    var cut = false;
    var peer = false;
    node.id = id++;
    node.gain = 0;
    node.excl = false;
    node.reason = '';
    if(depth === 0) return;
    for(i = 1; i < path.length; i++){
      /* 중간 지위는 자기보다 낮은 지위에서만 몫을 가져간다(동급·추월 하위에서는 발생 없음) */
      if(G05SIM_ORDER[path[i].rank] > G05SIM_ORDER[node.rank]) mid = Math.max(mid, G05SIM_RATE[path[i].rank] || 0);
      else if((G05SIM_RATE[path[i].rank] || 0) > 0) peer = true;
      if(path[i].excl) cut = true;
    }
    if(G05SIM_ORDER[node.rank] >= G05SIM_ORDER[root.rank]){
      node.excl = true;
      node.reason = '김영희와 동급·추월 지위 조직은 제외되어 0P입니다.';
    }else if(cut){
      node.excl = true;
      node.reason = '동급·추월 조직의 하위는 제외되어 0P입니다.';
    }else if(!node.base){
      node.reason = 'Base 사업자를 유지하지 못한 회원은 산정하지 않아 0P입니다.';
    }else{
      gain = Math.max(0, Math.min(5, rate) - mid);
      if(mid > 0) node.reason = '중간 지위가 먼저 ' + mid + 'P를 가져가 ' + gain + 'P만 남습니다.';
      else if(peer) node.reason = '동급 이상의 하위에서는 중간 지위의 몫이 발생하지 않아 ' + gain + 'P가 김영희에게 옵니다.';
      else node.reason = 'Base 사업자 1명당 ' + gain + 'P가 김영희에게 들어옵니다.';
    }
    node.gain = gain;
    total += gain;
  });
  return { total: total };
}

function guide05SimN(rank, base, kids){
  return { rank: rank, base: !!base, kids: kids || [], gain: 0 };
}

/* 쉬움: 본인 SP — 동급(SP)·추월(FC) 조직은 비활성(0P), 나머지 Base 사업자는 3P씩 → 6명 × 3P = 18P */
function guide05SimEasyTree(){
  return guide05SimN('SP', true, [
    guide05SimN('JP', true, [
      guide05SimN('P', true, [guide05SimN('P', true)]),
      guide05SimN('P', true)
    ]),
    guide05SimN('FC', true, [guide05SimN('P', true)]),
    guide05SimN('P', true, [
      guide05SimN('SP', true, [guide05SimN('P', true)]),
      guide05SimN('P', true)
    ])
  ]);
}

/* 보통: 본인 GC — 중간 SP·FC 차감, 동급 SP 아래는 차감 없음, 파란 회원 0P, 동급(GC) 조직 제외 → 20P */
function guide05SimNormalTree(){
  return guide05SimN('GC', true, [
    guide05SimN('SP', true, [
      guide05SimN('P', true),
      guide05SimN('SP', true, [guide05SimN('P', true), guide05SimN('P', false)])
    ]),
    guide05SimN('FC', true, [
      guide05SimN('P', false, [guide05SimN('P', true)]),
      guide05SimN('GC', true, [guide05SimN('P', true)])
    ])
  ]);
}

/* 어려움: 본인 GC — 보통과 같은 구조에서 좌측 1대 SP→FC, 우측 1대 FC→DC(Base 미유지).
   우측 DC는 본인(GC)보다 높은 추월 지위라 조직 전체 0P, 좌측은 FC 4P가 먼저 빠지고 남은 몫만 → 5 + 1 + 1 + 1 = 8P */
function guide05SimHardTree(){
  return guide05SimN('GC', true, [
    guide05SimN('FC', true, [
      guide05SimN('P', true),
      guide05SimN('SP', true, [guide05SimN('P', true), guide05SimN('P', false)])
    ]),
    guide05SimN('DC', false, [
      guide05SimN('P', false, [guide05SimN('P', true)]),
      guide05SimN('GC', true, [guide05SimN('P', true)])
    ])
  ]);
}

/* 지위 메달: asset_design 의 RANK MEDAL(lev_*) 디자인 그대로, 크기만 42px 기준 */
function guide05SimMedal(rank){
  var K = G04Kit;
  var node = K.el('div', 'g05sim-medal');
  var medal = K.el('div', 'lev_' + rank.toLowerCase(), rank);
  medal.setAttribute('aria-label', rank + ' 지위');
  node.appendChild(medal);
  return node;
}

/* 멤버 옆 선택지: 정답 + 오답 2개(0P/5P/3P/2P 중) */
function guide05SimOptions(node){
  var pool = [0, 5, 3, 2];
  var out = [node.gain];
  var i;
  if(!node.base && !node.excl) return [0, 3];
  for(i = 0; i < pool.length && out.length < 3; i++){
    if(pool[i] !== node.gain) out.push(pool[i]);
  }
  return out.sort(function(x, y){ return x - y; });
}

/* 조직도 화면(왼쪽 모션 영역) */
function setupGuide05SimBuild(canvas, step, handlers){
  var K = G04Kit;
  var m = K.mountStack(canvas, 'd4');
  var board = K.el('div', 'g04-board g04sim-board g05sim-board');
  var goal = K.el('div', 'g05sim-note');
  var tree = K.el('div', 'g04-tree g05sim-tree');
  var svg = K.svgLayer();
  var root = step.build();
  var UNIT = 186;
  var ROW = 160;
  var nodes = [];
  var leaf = 0;
  var tagWrap = K.el('div', 'g05sim-tag', '');
  var legend = K.el('div', 'g05sim-legend');
  var maxDepth = 0;
  var hasBlue = false;
  var paths;
  var links = [];

  guide05SimPayout(root);
  step.rateLines.forEach(function(t){ goal.appendChild(K.el('div', 'g05sim-noteline', '· ' + t)); });

  function place(node, depth){
    var i;
    var xs = [];
    maxDepth = Math.max(maxDepth, depth);
    node.depth = depth;
    if(!node.kids.length){
      node.x = leaf * UNIT + 52;
      leaf++;
    }else{
      for(i = 0; i < node.kids.length; i++){
        place(node.kids[i], depth + 1);
        xs.push(node.kids[i].x);
      }
      node.x = (xs[0] + xs[xs.length - 1]) / 2;
    }
  }

  function makeNode(node){
    var kind = node.depth === 0 ? 'self' : (node.base ? 'partner' : 'plain');
    var lock = !!step.lockExcluded && node.excl;
    var mem = K.member({ id: 'g05sim-n' + node.id, label: node.depth === 0 ? '김영희' : node.depth + '대', kind: kind, size: 'sm' });
    var el = K.el('div', 'g05sim-node' + (lock ? ' is-lock' : '') + (node.depth === 0 ? ' is-self' : ''));
    var pick = null;
    if(!node.base) hasBlue = true;
    if(node.base) G05.baseCap(mem, true, false);
    mem.fig.appendChild(guide05SimMedal(node.rank));
    el.appendChild(mem.wrap);
    if(node.depth === 0) mem.fig.appendChild(guide05SimWho());
    el.style.left = (node.x - 42) + 'px';
    el.style.top = (node.depth * ROW) + 'px';
    node.el = el;
    node.mem = mem;
    node.btns = [];
    if(node.depth > 0){
      pick = K.el('div', 'g05sim-pick');
      if(lock){
        pick.classList.add('is-fixed');
        pick.appendChild(K.el('span', 'g05sim-fixv', '0P'));
        pick.appendChild(K.el('span', 'g05sim-fixl', '제외'));
      }else{
        node.options = guide05SimOptions(node);
        node.options.forEach(function(v){
          var b = K.el('button', 'g05sim-opt', v + 'P');
          b.type = 'button';
          b.setAttribute('data-id', String(node.id));
          b.setAttribute('data-val', String(v));
          b.addEventListener('click', function(){ handlers.onPick(node.id, v); });
          node.btns.push(b);
          pick.appendChild(b);
        });
      }
      node.pickEl = pick;
      el.appendChild(pick);
    }
    tree.appendChild(el);
    nodes.push(node);
    node.kids.forEach(makeNode);
  }

  place(root, 0);
  tree.style.width = (leaf * UNIT) + 'px';
  tree.style.height = (maxDepth * ROW + 112) + 'px';
  tree.appendChild(svg);
  makeNode(root);
  guide05SimWalk(root, function(node){
    node.kids.forEach(function(kid){ links.push([node, kid]); });
  });
  paths = K.addPaths(svg, links.length);

  tagWrap.innerHTML = '매칭보너스 <b>?</b>P';
  root.mem.fig.appendChild(tagWrap);

  legend.innerHTML =
    '<span class="g05sim-lg"><span class="g05sim-lgdot is-self"></span>김영희</span>' +
    '<span class="g05sim-lg"><span class="g05sim-lgdot is-base"></span>Base 사업자</span>' +
    (hasBlue ? '<span class="g05sim-lg"><span class="g05sim-lgdot is-blue"></span>Base 미유지 회원</span>' : '') +
    '<span class="g05sim-lg g05sim-lgrank">' + (step.legendRanks || ['JP', 'P', 'SP', 'FC', 'GC']).map(function(r){ return '<span class="g05sim-medal is-lg"><span class="lev_' + r.toLowerCase() + '">' + r + '</span></span>'; }).join('') + '지위</span>';

  board.appendChild(goal);
  board.appendChild(tree);
  board.appendChild(legend);
  m.stage.appendChild(board);
  m.stage._g04GroupInset = 0.95;
  Guide05SimLayout.bind({ canvas: canvas, inner: m.inner, stage: m.stage, badge: null });
  Guide05SimLayout.schedule();

  /* 패널 가로를 모션 영역의 95%로: 높이 기준 축척(s) 에서 가로가 95%가 되도록 보드 폭을 늘린다 */
  function widen(){
    var s;
    var target;
    board.style.width = '';
    if(!canvas.clientWidth || !canvas.clientHeight || !board.offsetHeight) return;
    s = (canvas.clientHeight * 0.95) / board.offsetHeight;
    target = Math.ceil((canvas.clientWidth * 0.95) / s);
    if(target > board.offsetWidth) board.style.width = target + 'px';
    Guide05SimLayout.schedule();
  }
  window.requestAnimationFrame(widen);
  window.setTimeout(widen, 250);
  if(!window._g05simWiden){
    window._g05simWiden = true;
    window.addEventListener('resize', function(){ if(window._g05simWidenFn) window._g05simWidenFn(); });
  }
  window._g05simWidenFn = widen;

  window.requestAnimationFrame(function(){
    links.forEach(function(l, n){
      K.drawLine(tree, svg, paths, n, l[0].mem.icon, l[1].mem.icon, 1, 0.1, false);
    });
  });

  return { simBuild: true, stage: m.stage, board: board, goal: goal, tree: tree, root: root, nodes: nodes, tag: tagWrap };
}

/* 포인트를 계산하는 대상: 멤버 에셋 좌측 상단에서 대각선으로 가리키는 굵은 화살표 */
function guide05SimWho(){
  var K = G04Kit;
  var who = K.el('div', 'g04sim-who');
  who.innerHTML = '<svg viewBox="0 0 64 64" width="100%" height="100%" aria-hidden="true"><defs><linearGradient id="g04sim-ag" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#118839"/><stop offset="0.5" stop-color="#09794D"/><stop offset="1" stop-color="#107474"/></linearGradient></defs><g transform="rotate(45 32 32)"><polygon points="62,32 5,9 21,32 5,55" fill="url(#g04sim-ag)"/></g></svg>';
  who.setAttribute('aria-label', '김영희의 포인트를 계산합니다');
  return who;
}

/* 글자 없는 코인 하나가 천천히 회전하며 김영희에게 들어가는 연출 */
function guide05SimCoins(A, id, val){
  var K = G04Kit;
  var from = null;
  var root = A.nodes[0];
  var board = A.board;
  var br;
  var r;
  var fr;
  var tr;
  var sx;
  var sy;
  var ex;
  var ey;
  var count;
  var i;
  A.nodes.forEach(function(n){ if(n.id === id) from = n; });
  if(!from || !root || from === root || !(val > 0) || !from.mem || !root.mem) return;
  if(!board.animate) return;
  br = board.getBoundingClientRect();
  r = board.offsetWidth ? br.width / board.offsetWidth : 1;
  if(!(r > 0)) r = 1;
  fr = from.mem.icon.getBoundingClientRect();
  tr = root.mem.icon.getBoundingClientRect();
  sx = (fr.left + fr.width / 2 - br.left) / r - 13;
  sy = (fr.top + fr.height / 2 - br.top) / r - 13;
  ex = (tr.left + tr.width / 2 - br.left) / r - 13;
  ey = (tr.top + tr.height * 0.45 - br.top) / r - 13;
  count = 1;
  for(i = 0; i < count; i++){
    (function(n){
      var coin = K.el('div', 'g05sim-coin'); coin.textContent = 'P';
      var mx = (sx + ex) / 2;
      var my = (sy + ey) / 2 - 18;
      board.appendChild(coin);
      coin.animate([
        { transform: 'perspective(260px) translate(' + sx + 'px,' + sy + 'px) rotateY(0deg) scale(.7)', opacity: 0 },
        { transform: 'perspective(260px) translate(' + (sx + (mx - sx) * 0.3) + 'px,' + (sy + (my - sy) * 0.4) + 'px) rotateY(180deg) scale(1)', opacity: 1, offset: 0.2 },
        { transform: 'perspective(260px) translate(' + mx + 'px,' + my + 'px) rotateY(360deg) scale(1)', opacity: 1, offset: 0.55 },
        { transform: 'perspective(260px) translate(' + ex + 'px,' + ey + 'px) rotateY(720deg) scale(.7)', opacity: 0.1 }
      ], { duration: 1800, delay: 0, easing: 'ease-in-out', fill: 'both' }).onfinish = function(){
        if(coin.parentNode) coin.parentNode.removeChild(coin);
        if(n === count - 1){
          root.mem.icon.classList.add('g04-pulse');
          window.setTimeout(function(){ root.mem.icon.classList.remove('g04-pulse'); }, 700);
        }
      };
    })(i);
  }
}

/* 선택 가이드: 선택지 패널 바깥 상단에 ▼ Click! 표시 (정답 힌트는 주지 않는다) */
function guide05SimGuide(A){
  var K = G04Kit;
  var panels = [];
  var touched = {};
  var hidden = false;
  var timers = [];

  A.nodes.forEach(function(n){
    var b;
    if(n.depth === 0 || !n.pickEl || !n.btns.length) return;
    b = K.el('div', 'g04sim-click is-hidden');
    b.appendChild(K.el('span', 'g04sim-click-arrow', '\u25BC'));
    b.appendChild(K.el('span', 'g04sim-click-txt', 'Click!'));
    A.board.appendChild(b);
    panels.push({ id: n.id, el: n.pickEl, badge: b });
  });

  function place(){
    var br = A.board.getBoundingClientRect();
    var r = A.board.offsetWidth ? br.width / A.board.offsetWidth : 1;
    var i;
    var pr;
    if(!(r > 0)) r = 1;
    for(i = 0; i < panels.length; i++){
      pr = panels[i].el.getBoundingClientRect();
      panels[i].badge.style.left = ((pr.left + pr.width / 2 - br.left) / r) + 'px';
      panels[i].badge.style.top = ((pr.top - br.top) / r - 4) + 'px';
    }
  }

  function clearTimers(){
    while(timers.length) window.clearTimeout(timers.pop());
  }

  function show(){
    var i;
    place();
    for(i = 0; i < panels.length; i++){
      panels[i].badge.classList.toggle('is-hidden', hidden || !!touched[panels[i].id]);
    }
    clearTimers();
    timers.push(window.setTimeout(place, 150));
    timers.push(window.setTimeout(place, 700));
  }

  timers.push(window.setTimeout(show, 800));

  return {
    touch: function(id){ touched[id] = true; show(); },
    update: function(isSolved){ hidden = !!isSolved; if(hidden) show(); },
    place: function(){ place(); }
  };
}

var Guide05Simulator = (function(){
  var KEYS = ['A', 'B', 'C'];

  var STEPS = [
    {
      mode: 'quiz', config: Guide05Scene01Config, scene: Guide05Scene01,
      setup: setupGuide05Scene01, run: runGuide05Scene01,
      title: '매칭보너스 수혜 조건',
      question: '매칭보너스를 받기 위한 본인 조건은?',
      choices: [
        'Base 사업자 유지 + SP 이상 지위여야 받는다',
        '추천 회원이 있으면 지위와 관계없이 받는다',
        'Base 사업자 자격만 있으면 모든 지위에서 받는다'
      ],
      answer: 0,
      feedback: '본인이 Base 사업자를 유지하고 SP 이상 지위일 때 받을 수 있습니다.'
    },
    {
      mode: 'quiz', config: Guide05Scene02Config, scene: Guide05Scene02,
      setup: setupGuide05Scene02, run: runGuide05Scene02,
      title: '지위별 매칭보너스',
      question: '본인이 FC일 경우, 하위 베이스사업자 1명당 받을 수 있는 포인트로 알맞은 것은?',
      choices: ['최대 3 포인트', '최대 4 포인트', '최대 5 포인트'],
      answer: 1,
      feedback: 'FC는 하위 Base 사업자 1명당 4P를 받습니다. (SP 3P, FC 4P, GC·DC·RF 5P)'
    },
    {
      mode: 'quiz', config: Guide05Scene03Config, scene: Guide05Scene03,
      setup: setupGuide05Scene03, run: runGuide05Scene03,
      title: '산정에서 제외되는 조건',
      question: '매칭보너스 포인트 산정 시 제외되는 조건은?',
      choices: [
        '하위 조직의 Base 사업자',
        '본인보다 낮은 지위의 조직',
        '본인 지위와 동급&추월 조직'
      ],
      answer: 2,
      feedback: '본인 지위와 동급이거나 추월된 조직의 Base사업자 포인트는 산정에서 제외됩니다.'
    },
    {
      mode: 'quiz', config: Guide05Scene04Config, scene: Guide05Scene04,
      setup: setupGuide05Scene04, run: runGuide05Scene04,
      title: '남은 포인트는 상위로',
      question: '본인(GC), 직1대(SP), 직2대(P) 모두 Base사업자일때 직2대에서 발생된 5포인트 중 본인에게 이어지는 포인트는?',
      choices: [
        '2 포인트',
        '3 포인트',
        '5 포인트'
      ],
      answer: 0,
      feedback: '1대 SP가 3P를 먼저 받고, 남은 2P가 상위인 본인(GC)에게 이어집니다.'
    },
    {
      mode: 'build', title: '매칭보너스 계산하기 (하)', lockExcluded: true,
      prompt: '조직도를 보고 각 멤버별로 김영희(SP)에게 발생되는 매칭포인트를 선택하여 계산해보세요.',
      rateLines: ['SP는 하위 Base사업자 1명당 3P', '동급&추월 조직은 포인트 X'],
      build: guide05SimEasyTree,
      success: '활성 멤버 6명 × 3P = 18P입니다. 김영희와 동급(SP)·추월(FC) 조직은 0P로 제외됩니다.'
    },
    {
      mode: 'build', title: '매칭보너스 계산하기 (중)', lockExcluded: false,
      prompt: '조직도를 보고 각 멤버별로 김영희(GC)에게 발생되는 매칭포인트를 선택하여 계산해보세요.',
      rateLines: ['SP : 3P', 'FC : 4P', 'GC↑~ : 5P', '남은 몫은 상위로', '동급&추월 조직은 포인트 X'],
      build: guide05SimNormalTree,
      success: '합계 20P입니다. 중간 SP·FC는 자기보다 낮은 지위에서만 몫을 가져가고, 동급 SP 아래는 5P가 그대로 김영희에게 옵니다. 김영희와 동급인 GC의 조직은 0P입니다.'
    },
    {
      mode: 'build', title: '매칭보너스 계산하기 (상)', lockExcluded: false, voicePart: 'sim06',
      prompt: '조직도를 보고 각 멤버별로 김영희(GC)에게 발생되는 매칭포인트를 선택하여 계산해보세요.',
      rateLines: ['SP : 3P', 'FC : 4P', 'GC↑~ : 5P', '남은 몫은 상위로', '동급&추월 조직은 포인트 X'],
      legendRanks: ['JP', 'P', 'SP', 'FC', 'GC', 'DC'],
      build: guide05SimHardTree,
      success: '합계 8P입니다. 1대 F.C에서 발생한 5P는 김영희가 모두 받습니다. 2대 P와 S.P에서 각각 발생한 5P는 F.C가 4P씩 받고 김영희가 1P씩 받습니다. 3대 P에서 발생한 5P는 S.P가 3P, F.C가 1P, 김영희가 1P를 받습니다. 우측 D.C 하위 조직은 추월 조직으로 제외됩니다.'
    }
  ];

  var motionToken = 0;
  var index = 0;
  var solved = [];
  var saved = [];
  var board = null;
  var currentAssets = null;

  function canvasEl(){ return document.getElementById('motion-canvas'); }

  function copyState(st){
    var out = { picks: {}, bad: {} };
    var k;
    if(st && st.picks) for(k in st.picks) out.picks[k] = st.picks[k];
    return out;
  }

  function releaseScenes(){
    var i;
    for(i = 0; i < STEPS.length; i++){
      if(STEPS[i].scene && STEPS[i].scene.reset) STEPS[i].scene.reset();
    }
    Guide05SimLayout.unbind();
  }

  function simCtx(token, config){
    return {
      canvas: canvasEl(),
      sceneDuration: config.duration || 0,
      mediaTitleMs: (config.media && config.media.titleMs) || 0,
      sceneIndex: 0,
      isFollowUp: false,
      isCancelled: function(){ return token !== motionToken; },
      reportProgress: function(){}
    };
  }

  function launchMotion(stepIndex, token){
    var step = STEPS[stepIndex];
    var canvas = canvasEl();
    var ctx;
    var tl;
    var job;
    releaseScenes();
    currentAssets = null;
    if(token !== motionToken || !canvas || !step) return;
    if(step.mode === 'quiz'){
      Guide04.resetScene(step.config.canvasCls);
      Guide04.mountStage(canvas, step.config.canvasCls);
      /* 퀴즈 구간은 타이틀 뱃지 없이 바로 본 그래픽부터 보여준다 */
      step.config.media.titleMs = 0;
      currentAssets = step.setup(canvas);
      if(currentAssets) currentAssets.badge = null;
      ctx = simCtx(token, step.config);
      tl = Guide04.timeline(ctx);
      job = step.run(tl, currentAssets, ctx);
      if(job && job.catch) job.catch(function(){});
      return;
    }
    Guide04.resetScene('g04-sim-canvas');
    Guide04.mountStage(canvas, 'g04-sim-canvas');
    currentAssets = setupGuide05SimBuild(canvas, step, { onPick: onPick });
    currentAssets.guide = guide05SimGuide(currentAssets);
  }

  /* ───── 문제풀이 상태 반영 ───── */
  function sumPicks(A, st){
    var total = 0;
    var any = false;
    A.nodes.forEach(function(n){
      if(n.depth === 0) return;
      if(st.picks[n.id] != null){ total += st.picks[n.id]; any = true; }
    });
    return any ? total : null;
  }

  function applyBuild(){
    var step = STEPS[index];
    var A = currentAssets;
    var st = board;
    var isSolved = !!solved[index];
    var total;
    if(!step || step.mode !== 'build' || !A || !A.simBuild || !st) return;
    A.nodes.forEach(function(n){
      if(n.depth === 0) return;
      n.btns.forEach(function(b){
        b.classList.toggle('is-on', st.picks[n.id] === Number(b.getAttribute('data-val')));
        b.disabled = isSolved;
      });
      if(n.pickEl) n.pickEl.classList.toggle('is-bad', !!st.bad[n.id] && !isSolved);
      n.el.classList.toggle('is-dim', !!n.excl && (isSolved || !!step.lockExcluded));
      n.el.classList.toggle('is-ok', isSolved);
    });
    total = sumPicks(A, st);
    if(step.lockExcluded && total == null) total = null;
    A.tag.innerHTML = '매칭보너스 <b>' + (total == null ? '?' : total) + '</b>P';
    A.goal.classList.toggle('is-met', isSolved);
    if(A.guide) A.guide.update(isSolved);
    Guide05SimLayout.schedule();
  }

  function onPick(id, val){
    if(solved[index] || !board) return;
    SimSfx.play('next');
    board.picks[id] = val;
    board.bad[id] = false;
    applyBuild();
    if(currentAssets && currentAssets.guide) currentAssets.guide.touch(id);
    if(currentAssets) guide05SimCoins(currentAssets, id, val);
  }

  function needNodes(){
    return currentAssets.nodes.filter(function(n){
      return n.depth > 0 && !(STEPS[index].lockExcluded && n.excl);
    });
  }

  function failText(step, st){
    var need = needNodes();
    var wrong = [];
    var i;
    var empty = 0;
    for(i = 0; i < need.length; i++){
      if(st.picks[need[i].id] == null){ empty++; continue; }
      if(st.picks[need[i].id] !== need[i].gain) wrong.push(need[i]);
    }
    if(empty) return '아직 몫을 고르지 않은 멤버가 ' + empty + '명 있습니다. 모든 멤버를 선택해 주세요.';
    need.forEach(function(n){ st.bad[n.id] = wrong.indexOf(n) >= 0; });
    applyBuild();
    return wrong.length + '명의 몫이 달라요. 붉게 표시된 멤버부터 확인해 보세요. 힌트: ' + wrong[0].reason;
  }

  /* ───── 패널 ───── */
  function setText(id, text){
    var el = document.getElementById(id);
    if(!el) return;
    el.classList.remove('is-hidden');
    if(el.tagName === 'H2') el.innerHTML = text;
    else el.textContent = text;
  }

  function showQuestion(){
    var q = document.getElementById('sim-question-panel');
    var result = document.getElementById('sim-result-panel');
    if(q) q.classList.remove('is-hidden');
    if(result) result.classList.add('is-hidden');
  }

  function syncQuizCompact(){
    document.body.classList.toggle('sim-quiz-compact', !!STEPS[index]);
  }

  function stepMark(stepIndex){
    var step = STEPS[stepIndex];
    if(step && step.label) return step.label;
    return String(stepIndex + 1);
  }

  function setChrome(stepIndex, done){
    var total = STEPS.length;
    var num = document.getElementById('sim-step-number');
    var fill = document.getElementById('sim-progress-fill');
    var bar = document.getElementById('sim-progress-track');
    var prev = document.getElementById('sim-btn-prev');
    var next = document.getElementById('sim-btn-next');
    var pct = done ? 100 : Math.round((stepIndex / total) * 100);
    if(num) num.textContent = (done ? total : (stepIndex + 1)) + ' / ' + total;
    if(fill) fill.style.width = pct + '%';
    if(bar) bar.setAttribute('aria-valuenow', String(pct));
    if(prev) prev.disabled = !done && stepIndex <= 0;
    if(next) next.disabled = done || !solved[stepIndex];
  }

  function showFeedback(ok, text){
    var feedback = document.getElementById('sim-feedback');
    if(!feedback) return;
    feedback.className = 'sim-feedback ' + (ok ? 'sim-feedback-correct' : 'sim-feedback-incorrect');
    feedback.innerHTML = '<span class="sim-feedback-icon"></span><span class="sim-feedback-text"></span>';
    feedback.querySelector('.sim-feedback-icon').textContent = ok ? '✓' : '!';
    feedback.querySelector('.sim-feedback-text').textContent = text;
  }

  function showNext(){
    var next = document.getElementById('sim-next-btn');
    if(!next) return;
    next.classList.remove('is-hidden');
    next.disabled = false;
    next.textContent = index >= STEPS.length - 1 ? '결과 보기' : '다음 단계';
  }

  function hideNext(){
    var next = document.getElementById('sim-next-btn');
    var feedback = document.getElementById('sim-feedback');
    if(next){
      next.classList.add('is-hidden');
      next.disabled = true;
    }
    if(feedback){
      feedback.className = 'sim-feedback is-hidden';
      feedback.innerHTML = '';
    }
  }

  /* ───── 퀴즈 ───── */
  function lockQuiz(step){
    var buttons = document.querySelectorAll('.sim-choice-btn');
    var i;
    for(i = buttons.length - 1; i >= 0; i--){
      if(Number(buttons[i].getAttribute('data-index')) !== step.answer){
        if(buttons[i].parentNode) buttons[i].parentNode.removeChild(buttons[i]);
        continue;
      }
      buttons[i].disabled = true;
      buttons[i].classList.add('is-locked', 'is-correct-choice');
    }
    showFeedback(true, step.feedback);
    showNext();
    setChrome(index, false);
  }

  function onChoice(ev){
    var step = STEPS[index];
    var btn = ev.currentTarget;
    var picked = Number(btn.getAttribute('data-index'));
    if(!step || step.mode !== 'quiz' || solved[index] || btn.disabled) return;
    if(picked !== step.answer){
      btn.classList.remove('is-wrong');
      void btn.offsetWidth;
      btn.classList.add('is-wrong');
      SimSfx.play('wrong');
      showFeedback(false, '다시 한번 골라 보세요.');
      return;
    }
    SimSfx.play('correct');
    solved[index] = true;
    lockQuiz(step);
  }

  function renderChoices(step){
    var host = document.getElementById('sim-choices');
    var order;
    var n;
    var j;
    var t;
    var i;
    var btn;
    var key;
    var text;
    if(!host) return;
    host.innerHTML = '';
    hideNext();
    /* 보기 순서를 무작위로 섞는다(정답 판정은 원래 인덱스 data-index 기준이라 그대로) */
    order = [];
    for(i = 0; i < step.choices.length; i++) order.push(i);
    for(i = order.length - 1; i > 0; i--){
      j = Math.floor(Math.random() * (i + 1));
      t = order[i]; order[i] = order[j]; order[j] = t;
    }
    for(n = 0; n < order.length; n++){
      i = order[n];
      btn = document.createElement('button');
      btn.type = 'button';
      btn.className = 'sim-choice-btn';
      btn.setAttribute('data-index', String(i));
      key = document.createElement('span');
      key.className = 'sim-choice-key';
      key.textContent = KEYS[n] || String(n + 1);
      text = document.createElement('span');
      text.className = 'sim-choice-text';
      text.textContent = step.choices[i];
      btn.appendChild(key);
      btn.appendChild(text);
      btn.addEventListener('click', onChoice);
      host.appendChild(btn);
    }
    if(solved[index]) lockQuiz(step);
  }

  /* ───── 문제풀이 ───── */
  function buildMet(step, st){
    var need = needNodes();
    var i;
    for(i = 0; i < need.length; i++){
      if(st.picks[need[i].id] !== need[i].gain) return false;
    }
    return true;
  }

  function onBuildJudge(){
    var step = STEPS[index];
    var judge;
    if(!step || solved[index]) return;
    if(!buildMet(step, board)){
      SimSfx.play('wrong');
      showFeedback(false, failText(step, board));
      return;
    }
    SimSfx.play('correct');
    solved[index] = true;
    saved[index] = copyState(board);
    applyBuild();
    judge = document.querySelector('.sim-judge');
    if(judge){
      judge.textContent = '정답';
      judge.classList.add('is-met');
      judge.disabled = true;
    }
    showFeedback(true, step.success);
    showNext();
    setChrome(index, false);
  }

  function renderBuild(step){
    var host = document.getElementById('sim-choices');
    var row;
    var judge;
    if(!host) return;
    board = copyState(solved[index] && saved[index] ? saved[index] : null);
    host.innerHTML = '';
    row = document.createElement('div');
    row.className = 'sim-actions';
    judge = document.createElement('button');
    judge.type = 'button';
    judge.className = 'sim-judge';
    judge.textContent = '정답 확인';
    judge.addEventListener('click', onBuildJudge);
    row.appendChild(judge);
    host.appendChild(row);
    hideNext();
    applyBuild();
    if(solved[index]){
      judge.textContent = '정답';
      judge.classList.add('is-met');
      judge.disabled = true;
      showFeedback(true, step.success);
      showNext();
    }
  }

  /* ───── 결과 · 이동 ───── */
  function showResult(){
    var q = document.getElementById('sim-question-panel');
    var result = document.getElementById('sim-result-panel');
    var summary = document.getElementById('sim-result-summary');
    var lines = [
      '매칭보너스는 Base 사업자 유지 + SP 이상 지위에서 받는다',
      '하위 Base 사업자 1명당 SP 3P, FC 4P, GC 이상 5P',
      '하위가 받고 남은 포인트만 상위로 이어지고, 동급·추월 조직은 제외된다'
    ];

    var i;
    var item;
    if(q) q.classList.add('is-hidden');
    if(result) result.classList.remove('is-hidden');
    document.body.classList.remove('sim-quiz-compact');
    setText('sim-result-chapter', '매칭보너스 알아보기');
    setText('sim-result-title', '학습 완료!');
    if(summary){
      summary.innerHTML = '';
      for(i = 0; i < lines.length; i++){
        item = document.createElement('li');
        item.className = 'sim-result-item';
        item.innerHTML = '<span class="sim-result-icon" aria-hidden="true">&#10003;</span><span class="sim-result-text"></span>';
        item.querySelector('.sim-result-text').textContent = lines[i];
        summary.appendChild(item);
      }
    }
    setChrome(STEPS.length, true);
    if(typeof SimVoice !== 'undefined') SimVoice.playClose('guide05');
    releaseScenes();
    if(typeof GuideClosePanel !== 'undefined'){
      GuideClosePanel.showSimulatorEnd(canvasEl(), {
        title: '매칭보너스 알아보기',
        onRelearn: restart,
        onWatch: function(){ location.href = 'guide05_smartguide.asp?from=sim'; },
        onList: function(){ location.href = 'sim.asp'; }
      });
    }
  }

  function renderStep(){
    var step = STEPS[index];
    var label = document.getElementById('lo-scene-label');
    launchMotion(index, motionToken);
    showQuestion();
    setText('sim-step-label', 'STEP ' + stepMark(index));
    setText('scene-title-main', step.title);
    setText('sim-question', step.question || step.prompt);
    if(step.mode === 'quiz') renderChoices(step);
    else renderBuild(step);
    syncQuizCompact();
    setChrome(index, false);
    if(label) label.textContent = '매칭보너스 알아보기';
    if(typeof SimVoice !== 'undefined') SimVoice.playStep('guide05', index, STEPS[index].voicePart);
  }

  function reopen(stepIndex){
    if(stepIndex < 0 || stepIndex >= STEPS.length) return;
    solved[stepIndex] = false;
    saved[stepIndex] = null;
  }

  function go(nextIndex){
    if(nextIndex < 0 || nextIndex >= STEPS.length) return;
    motionToken++;
    index = nextIndex;
    reopen(index);
    renderStep();
  }

  function goNext(){
    if(!solved[index]) return;
    if(typeof ReadLog !== 'undefined') ReadLog.simulation('guide05', index + 1);
    if(index >= STEPS.length - 1){
      SimSfx.play('result');
      motionToken++;
      releaseScenes();
      showResult();
      return;
    }
    SimSfx.play('next');
    go(index + 1);
  }

  function goPrev(){
    var result = document.getElementById('sim-result-panel');
    if(result && !result.classList.contains('is-hidden')){
      reopen(index);
      motionToken++;
      renderStep();
      return;
    }
    reopen(index - 1);
    go(index - 1);
  }

  function restart(){
    var i;
    motionToken++;
    index = 0;
    for(i = 0; i < STEPS.length; i++){
      solved[i] = false;
      saved[i] = null;
    }
    renderStep();
  }

  function startSceneFromQuery(){
    var q = location.search.match(/[?&]scene=(\d+)/);
    var n = q ? parseInt(q[1], 10) : 1;
    if(!(n > 0) || n > STEPS.length) n = 1;
    index = n - 1;
  }

  function bind(){
    var prev = document.getElementById('sim-btn-prev');
    var next = document.getElementById('sim-btn-next');
    var panelNext = document.getElementById('sim-next-btn');
    var restartBtn = document.getElementById('sim-btn-restart');
    var relearn = document.getElementById('sim-btn-relearn');
    var watch = document.getElementById('sim-btn-watch-video');
    var back = document.getElementById('sim-btn-back-list');
    if(prev) prev.addEventListener('click', goPrev);
    if(next) next.addEventListener('click', goNext);
    if(panelNext) panelNext.addEventListener('click', goNext);
    if(restartBtn) restartBtn.addEventListener('click', restart);
    if(relearn) relearn.addEventListener('click', restart);
    if(watch) watch.addEventListener('click', function(){ location.href = 'guide05_smartguide.asp?from=sim'; });
    if(back) back.addEventListener('click', function(){ location.href = 'sim.asp'; });
  }

  function init(){
    var label = document.getElementById('lo-scene-label');
    var i;
    if(label) label.textContent = '매칭보너스 알아보기';
    document.title = '매칭보너스 알아보기 시뮬레이션 - ALTWELL SMART GUIDE';
    for(i = 0; i < STEPS.length; i++) solved[i] = false;
    bind();
    startSceneFromQuery();
    motionToken++;
    renderStep();
  }

  return { init: init };
})();

function closePlayer(){
  location.href = 'sim.asp';
}
</script>
