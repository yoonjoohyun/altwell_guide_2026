<%
' 리스트 V3 공용 도구줄 — 검색(밑줄형) + 정렬(번호순/최신순). 동작은 includes/list_filter_v3.js.asp
%>
    <div class="lv3-tools" role="search">
      <label class="lv3-search">
        <svg class="lv3-search-ic" viewBox="0 0 24 24" width="24" height="24" aria-hidden="true"><circle cx="10.5" cy="10.5" r="6.5" fill="none" stroke="currentColor" stroke-width="2.4"/><path d="M15.5 15.5 21 21" stroke="currentColor" stroke-width="2.4" stroke-linecap="round"/></svg>
        <input type="search" id="lv3-q" placeholder="검색" autocomplete="off" enterkeyhint="search" aria-label="제목이나 내용으로 콘텐츠 검색"/>
        <span class="lv3-count" id="lv3-count" aria-live="polite" hidden></span>
        <button type="button" class="lv3-q-clear" id="lv3-q-clear" aria-label="검색어 지우기" hidden></button>
      </label>
      <div class="lv3-sort" role="group" aria-label="정렬">
        <button type="button" class="lv3-sortbtn on" data-sort="no" aria-pressed="true">번호순</button>
        <span class="lv3-sort-dot" aria-hidden="true">·</span>
        <button type="button" class="lv3-sortbtn" data-sort="new" aria-pressed="false">최신순</button>
      </div>
    </div>
