<%
' 공통 헤더 — include 전에 설정:
'   NavSubTitle   (String) 서브 타이틀, 없으면 ""
'   NavShowMypage (Boolean) 마이페이지 버튼, 기본 False
'   NavMypageAsList (Boolean) True 이면 이 자리의 버튼을 '가이드 영상'(guide_v3.asp)으로 표시, 기본 False
If IsEmpty(NavSubTitle) Then NavSubTitle = ""
If IsEmpty(NavShowMypage) Then NavShowMypage = False
If IsEmpty(NavMypageAsList) Then NavMypageAsList = False
NavSubTitle = Trim(CStr(NavSubTitle))
%>
<nav id="nav">
  <div class="nav-logo nav-logo--img">
    <a class="nav-logo-mark-link" href="/" aria-label="ALTWELL 홈">
      <img class="nav-logo-mark" src="<%=GuideAppRoot()%>/images/logo_altwell.png" alt="ALTWELL" width="120" height="16"/>
    </a>
    <span class="nav-logo-divider" aria-hidden="true">｜</span>
    <button type="button" class="nav-logo-text" onclick="location.href='<%=GuideAppRoot()%>/index.asp'" aria-label="SMART GUIDE 홈">SMART GUIDE</button>
  </div>
  <span id="nav-page-title"<% If Len(NavSubTitle) = 0 Then %> class="is-empty"<% End If %>><%=Server.HTMLEncode(NavSubTitle)%></span>
  <div class="nav-spacer"></div>
  <% If NavMypageAsList Then %>
  <button type="button" class="nav-mypage" onclick="location.href='<%=GuideAppRoot()%>/guide_v3.asp'">가이드 영상</button>
  <% ElseIf NavShowMypage Then %>
  <button type="button" class="nav-mypage" onclick="location.href='<%=GuideAppRoot()%>/mypage_v3.asp'">마이페이지</button>
  <% End If %>
</nav>
