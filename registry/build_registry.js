/* 관리자 페이지 '스마트 가이드 신규 등록' 입력값 생성기
 *
 *   node registry/build_registry.js            → guide_admin_registry.json / .md 재생성 (재생시간은 ffprobe로 계산, ffprobe가 없으면 이전 값 유지)
 *   node registry/build_registry.js --check    → 저장된 JSON과 현재 프로젝트가 다르면 종료코드 1
 *
 * 자동으로 읽는 곳
 *   고유번호(id_num): includes/readLog.js.asp 의 GUIDE / SIM 표 (학습 트래킹에 쓰는 번호)
 *   제목·설명      : guide.asp(영상) / sim.asp(시뮬레이션) 리스트
 *   영상 섹션      : includes/series/guideNN/scenes/sceneNN.constants.js.asp 의 title (close 씬 제외)
 *   영상 재생시간  : 씬별 mediaSequence mp4 길이 합 + 씬 사이 gap(SceneTransition.gapMs) × (씬 수-1) → 초 단위 내림.
 *                   플레이어 리모콘의 총 시간(fmtMs: 내림)과 같은 값이다
 *   시뮬 섹션      : registry/sim_sections.json (수동 관리)
 * 시뮬레이션 재생시간은 고정값이 없어 0(폼 기본값)으로 둔다.
 */
var fs = require('fs'), path = require('path'), cp = require('child_process');
var ROOT = path.join(__dirname, '..');
var OUT_JSON = path.join(__dirname, 'guide_admin_registry.json');
var OUT_MD = path.join(__dirname, 'guide_admin_registry.md');
var argv = process.argv.slice(2);
function read(p){ return fs.readFileSync(path.join(ROOT, p), 'utf8').replace(/^\uFEFF/, ''); }
function plain(s){
  return s.replace(/<span class="lv3-new">.*?<\/span>/g, '').replace(/<[^>]+>/g, '')
    .replace(/&amp;/g, '&').replace(/&nbsp;/g, ' ').trim();
}
function parseList(file){
  var t = read(file), out = {}, m, re = /<li>[\s\S]*?<\/li>/g;
  while((m = re.exec(t))){
    var b = m[0];
    var no = (b.match(/lv3-no">(\d+)</) || [])[1];
    var nm = (b.match(/lv3-name">([\s\S]*?)<\/span>(?=\s*<span class="lv3-sum)/) || [])[1];
    var sm = (b.match(/lv3-sum">([\s\S]*?)<\/span>/) || [])[1];
    var lab = (b.match(/lv3-meta-sub">([\s\S]*?)<\/span>/) || [])[1];
    if(no) out[no] = { title: plain(nm || ''), desc: plain(sm || ''), label: plain(lab || '') };
  }
  return out;
}
function readLogIds(){
  var t = read('includes/readLog.js.asp'), out = { GUIDE: {}, SIM: {} };
  ['GUIDE', 'SIM'].forEach(function(k){
    var blk = (t.match(new RegExp('var ' + k + '\\s*=\\s*\\{([\\s\\S]*?)\\};')) || [])[1] || '', m, re = /(guide\d+):\s*\{\s*id:\s*(\d+),\s*title:\s*'([^']*)'/g;
    while((m = re.exec(blk))) out[k][m[1]] = { id: +m[2], title: m[3] };
  });
  return out;
}
function gapMs(){
  var m = read('includes/sceneTransition.js.asp').match(/var gapMs\s*=\s*(\d+)/);
  return m ? +m[1] : 3000;
}
/* 플레이어(SceneMedia.probeDurationPath)와 같이 파일마다 ms 반올림 */
function probe(file){
  return Math.round(parseFloat(cp.execFileSync('ffprobe', ['-v', 'error', '-show_entries', 'format=duration', '-of', 'csv=p=0', file]).toString()) * 1000);
}
function videoInfo(no){
  var dir = path.join(ROOT, 'includes/series/guide' + no + '/scenes');
  var vdir = path.join(ROOT, 'voice/guide_season01/guide' + no);
  var files = fs.readdirSync(dir).filter(function(f){ return /^scene\d+\.constants\.js\.asp$/.test(f); }).sort();
  var sections = [], total = 0, n = 0;
  files.forEach(function(f){
    var t = read('includes/series/guide' + no + '/scenes/' + f);
    var title = (t.match(/^\s*title:\s*'([^']*)'/m) || [])[1] || '';
    var mp4 = []; t.replace(/file:\s*'([^']+\.mp4)'/g, function(_, x){ mp4.push(x); });
    var isClose = mp4.some(function(x){ return /close/.test(x); });
    n++;
    mp4.forEach(function(x){ var p = path.join(vdir, x); if(fs.existsSync(p)) total += probe(p); });
    if(!isClose) sections.push(title);
  });
  total += (n - 1) * gapMs();
  return { sections: sections, seconds: Math.floor(total / 1000), exactMs: total };
}

var prev = {}; try { prev = JSON.parse(fs.readFileSync(OUT_JSON, 'utf8')); } catch(e){}
var prevMap = {}; (prev.items || []).forEach(function(i){ prevMap[i.kind + i.id_num] = i; });
var guides = parseList('guide.asp'), sims = parseList('sim.asp'), ids = readLogIds();
var simSec = JSON.parse(fs.readFileSync(path.join(__dirname, 'sim_sections.json'), 'utf8'));
var items = [];
Object.keys(guides).sort().forEach(function(no){
  var g = guides[no], v, old = (prev.items || []).filter(function(i){ return i.kind === '가이드영상' && i.title === g.title; })[0];
  try { v = videoInfo(no); } catch(e){ v = old ? { sections: old.sections, seconds: old.seconds } : null; if(!v) throw e; process.stderr.write('ffprobe 사용 불가 → 이전 값 유지: guide' + no + '\n'); }
  if(v.exactMs && Math.abs((v.exactMs % 1000) - 500) > 400) process.stderr.write('주의: guide' + no + ' 합계 ' + (v.exactMs / 1000).toFixed(3) + '초 — 초 경계에 가까워 브라우저 측정과 1초 차이가 날 수 있음\n');
  var gk = 'guide' + no, gid = ids.GUIDE[gk], sid = ids.SIM[gk];
  if(!gid) throw new Error(gk + ' 가 includes/readLog.js.asp 의 GUIDE 에 없습니다 — 트래킹 번호를 먼저 등록하세요');
  items.push({ id_num: gid.id, tracking_title: gid.title, kind: '가이드영상', seconds: v.seconds, player_display: mmss(v.seconds), title: g.title, desc: g.desc, sections: v.sections });
  var s = sims[no];
  if(s && !sid) throw new Error(gk + ' 가 includes/readLog.js.asp 의 SIM 에 없습니다 — 트래킹 번호를 먼저 등록하세요');
  if(s) items.push({ id_num: sid.id, tracking_title: sid.title, kind: '시뮬레이션', seconds: 0, title: s.title, desc: s.desc, sections: simSec['guide' + no] || [] });
});
var json = JSON.stringify({ generatedFrom: 'guide.asp / sim.asp / series scenes / voice mp4', items: items }, null, 2) + '\n';
if(argv.indexOf('--check') >= 0){
  var cur = ''; try { cur = fs.readFileSync(OUT_JSON, 'utf8'); } catch(e){}
  if(cur.replace(/\r\n/g, '\n') === json){ console.log('registry OK'); process.exit(0); }
  console.log('registry 가 최신이 아닙니다. node registry/build_registry.js 를 실행하세요.'); process.exit(1);
}
function mmss(s){ return Math.floor(s / 60) + ':' + ('0' + (s % 60)).slice(-2); }
var md = ['# 스마트 가이드 관리자 등록 정보', '',
  '관리자 페이지 「스마트 가이드 신규 등록」 폼에 그대로 입력하는 값입니다. **이 파일은 자동 생성됩니다 — 직접 수정하지 말고 `node registry/build_registry.js` 로 재생성하세요.**', '',
  '- 고유번호(id_num)는 학습 트래킹(`includes/readLog.js.asp`)에 쓰는 번호와 같습니다. 영상 1·2·3·7·9, 시뮬레이션 4·5·6·8·10.',
  '- 섹션 번호(트래킹의 section)는 섹션 구성의 순서와 같습니다(영상은 씬 순서, 시뮬레이션은 단계 순서).',
  '- 영상 재생시간은 플레이어 리모콘에 표시되는 총 시간과 같은 계산(음성 길이 합 + 씬 간격, 초 단위 내림)입니다.',
  '- 시뮬레이션 재생시간은 고정값이 없어 폼 기본값 0 입니다.', ''];
items.forEach(function(i){
  md.push('## ' + i.kind + ' ' + String(i.id_num).padStart(2, '0') + ' · ' + i.title, '',
    '| 항목 | 값 |', '|---|---|',
    '| 고유번호 (id_num) | ' + i.id_num + ' |', '| 트래킹 title (참고) | ' + i.tracking_title + ' |', '| 구분 | ' + i.kind + ' |',
    '| 재생시간 (초) | ' + i.seconds + (i.seconds ? ' (플레이어 표시 ' + mmss(i.seconds) + ')' : '') + ' |',
    '| 제목 | ' + i.title + ' |', '| 설명 | ' + i.desc + ' |', '', '섹션 구성 (' + i.sections.length + '개)', '');
  i.sections.forEach(function(s, k){ md.push((k + 1) + '. ' + s); });
  md.push('');
});
fs.writeFileSync(OUT_JSON, json); fs.writeFileSync(OUT_MD, md.join('\n'));
console.log('written ' + items.length + ' items');
