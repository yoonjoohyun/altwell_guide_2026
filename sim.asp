<%@ Language=VBScript CodePage=65001 %>
<!--#include file="includes/asp_utf8.asp"-->
<html lang="ko">
<head>
<meta charset="utf-8"/>
<meta name="viewport" content="width=device-width,initial-scale=1.0"/>
<title>실습 콘텐츠 - ALTWELL SMART GUIDE</title>
<!--#include file="includes/fonts.asp"-->
<!--#include file="includes/main_css.asp"-->
<link rel="stylesheet" href="_css/list.css?v=20261222sort1"/>
<link rel="stylesheet" href="_css/page_loading.css?v=20261023load7"/>
</head>
<body class="d2 page-list lv3-page lv3-sim">
<%
NavSubTitle = "실습 콘텐츠"
NavShowMypage = True
%>
<!--#include file="includes/site_nav.asp"-->
<div class="list-page" id="sim-page">
  <div class="list-wrap">
    <header class="lv3-head">
      <div class="lv3-eyebrow">PRACTICE</div>
      <h1 class="lv3-title"><em>풀면서</em> 익히기</h1>
      <p class="lv3-desc">인터랙티브 학습 자료를 통해 가이드 영상의 내용을 복습해보세요.</p>
    </header>
    <nav class="lv3-tabs" aria-label="콘텐츠 구분">
      <a class="lv3-tab tab-g" href="<%=GuideAppRoot()%>/guide.asp">가이드 영상</a>
      <a class="lv3-tab tab-s on" href="<%=GuideAppRoot()%>/sim.asp" aria-current="page">실습 콘텐츠</a>
    </nav>
<!--#include file="includes/list_toolbar.asp"-->
    <ol class="lv3-list">
	<%
	  Function FormatPlayTime(ByVal v)
		  If IsObject(v) Then
			If v Is Nothing Then FormatPlayTime = "0분 0초" : Exit Function
			v = v.Value
		  End If
		  If Not IsNumeric(v) Then FormatPlayTime = "0분 0초" : Exit Function
		  If CLng(v) < 0 Then FormatPlayTime = "0분 0초" : Exit Function
		  FormatPlayTime = (CLng(v) \ 60) & "분 " & (CLng(v) Mod 60) & "초"
		End Function
	
	  conStr = Application("ConnectionString")

	  Set clsCon = Server.CreateObject("ComMTS.clsMTS")
	  Set rsInfo = Server.CreateObject("ADODB.RecordSet")

	  sqlInfo = " SELECT (select count(id_num) from t_bzguide_section where id_num=a.id_num) as section_count,* FROM t_bzguide_info a where div='s' ORDER BY id_num"

	  retVal = clsCon.GetRecordSet(conStr, sqlInfo)
	  If retVal Then
		Set rsInfo = clsCon.Rs
		i=1
		Do While Not rsInfo.EOF
		i = Right("0" & CStr(i), 2)
		
		playTimeStr = FormatPlayTime(rsInfo("play_time"))
	%>
      <li>
        <a class="lv3-row entry-nav-card" href="#" data-entry-href="<%=GuideAppRoot()%>/guide<%=i%>_simulator.asp">
          <span class="lv3-no"><%=i%></span>
          <span class="lv3-txt">
            <span class="lv3-name"><%=rsInfo("title")%><%if rsInfo("use_yn")="Y" then%><span class="lv3-new">NEW</span><%end if%></span>
            <span class="lv3-sum"><%=rsInfo("video_content")%></span>
            <span class="lv3-meta"><b>실습</b><span class="lv3-meta-sub">챕터 <%=rsInfo("section_count")%>개 </span></span>
          </span>
          <span class="lv3-side">
            <span class="lv3-arrow" aria-hidden="true"></span>
          </span>
        </a>
      </li>
    <%
		i=i+1
		rsInfo.movenext
		loop
	  end if
	%>
    </ol>
  </div>
<!--#include file="includes/list_footer.asp"-->
</div>
<!--#include file="includes/list_entry_nav.js.asp"-->
<!--#include file="includes/list_filter.js.asp"-->
</body>
</html>
