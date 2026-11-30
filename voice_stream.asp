<%@ Language=VBScript CodePage=65001 %>
<%
Option Explicit
Response.Buffer = True

Dim seriesId, sceneNum, partId, filePath, fso, stream, ext, contentType
Dim allowedSeries, i, ok, baseName

seriesId = Trim(Request("series"))
sceneNum = Trim(Request("scene"))
partId = LCase(Trim(Request("part")))

If seriesId = "" Or sceneNum = "" Then
  Response.Status = "404 Not Found"
  Response.End
End If

If Not RegExpTest("^[a-zA-Z0-9_]+$", seriesId) Then
  Response.Status = "404 Not Found"
  Response.End
End If

If Not RegExpTest("^[0-9]{2}$", sceneNum) Then
  Response.Status = "404 Not Found"
  Response.End
End If

allowedSeries = Array("guide01", "guide02", "guide03", "guide04", "guide05", "03_sep_growth")
ok = False
For i = 0 To UBound(allowedSeries)
  If LCase(seriesId) = LCase(allowedSeries(i)) Then
    ok = True
    Exit For
  End If
Next
If Not ok Then
  Response.Status = "404 Not Found"
  Response.End
End If

Set fso = Server.CreateObject("Scripting.FileSystemObject")

If Left(partId, 3) = "sim" Then
  filePath = FindSimVoice(fso, seriesId, partId)
ElseIf LCase(seriesId) = "guide01" Then
  filePath = FindGuide01Voice(fso, sceneNum, partId)
ElseIf LCase(seriesId) = "guide02" Then
  filePath = FindGuide02Voice(fso, sceneNum, partId)
ElseIf LCase(seriesId) = "guide03" Then
  filePath = FindGuide03Voice(fso, sceneNum, partId)
ElseIf LCase(seriesId) = "guide04" Then
  filePath = FindGuide04Voice(fso, sceneNum, partId)
ElseIf LCase(seriesId) = "guide05" Then
  filePath = FindGuide05Voice(fso, sceneNum, partId)
Else
  filePath = FindVoiceFile(fso, Server.MapPath("voice/" & seriesId & "/scene" & sceneNum))
End If

If filePath = "" Then
  Response.Status = "404 Not Found"
  Response.End
End If

ext = LCase(fso.GetExtensionName(filePath))
If ext = "mp4" Or ext = "m4a" Then
  contentType = "audio/mp4"
ElseIf ext = "mp3" Then
  contentType = "audio/mpeg"
Else
  Response.Status = "404 Not Found"
  Response.End
End If

Response.ContentType = contentType
Response.AddHeader "Cache-Control", "public, max-age=86400"
Response.AddHeader "Accept-Ranges", "bytes"

Set stream = Server.CreateObject("ADODB.Stream")
stream.Type = 1
stream.Open
stream.LoadFromFile filePath
Response.BinaryWrite stream.Read()
stream.Close
Set stream = Nothing
Set fso = Nothing
Response.End

Function RegExpTest(pattern, value)
  Dim re
  Set re = New RegExp
  re.Pattern = pattern
  re.IgnoreCase = True
  RegExpTest = re.Test(value)
End Function

Function FindVoiceFile(fso, baseNoExt)
  Dim exts, j, candidate
  exts = Array(".mp4", ".mp3", ".m4a")
  FindVoiceFile = ""
  For j = 0 To UBound(exts)
    candidate = baseNoExt & exts(j)
    If fso.FileExists(candidate) Then
      FindVoiceFile = candidate
      Exit Function
    End If
  Next
End Function

Function FindSimVoice(fso, seriesId, partId)
  Dim name, seriesKey
  seriesKey = LCase(seriesId)
  FindSimVoice = ""
  If seriesKey <> "guide01" And seriesKey <> "guide02" And seriesKey <> "guide03" And seriesKey <> "guide04" And seriesKey <> "guide05" Then Exit Function
  If partId = "simclose" Then
    name = seriesKey & "_step_close"
  ElseIf RegExpTest("^sim[0-9]{2}(-[12])?$", partId) Then
    name = seriesKey & "_step_" & Mid(partId, 4)
  Else
    Exit Function
  End If
  FindSimVoice = FindVoiceFile(fso, Server.MapPath("voice/guide_season01/" & seriesKey & "/sim/" & name))
End Function

Function FindGuide03Voice(fso, sceneNum, partId)
  Dim roots, names, r, n, basePath, found
  roots = Array("voice/guide_season01/guide03/")

  If partId = "title" Then
    names = Array("guide03_scene_" & sceneNum & "_title")
  ElseIf partId = "close" Then
    names = Array("guide03_scene_" & sceneNum & "_close")
  ElseIf partId = "02" Then
    names = Array("guide03_scene_" & sceneNum & "-02")
  Else
    names = Array("guide03_scene_" & sceneNum)
  End If

  FindGuide03Voice = ""
  For r = 0 To UBound(roots)
    For n = 0 To UBound(names)
      basePath = Server.MapPath(roots(r) & names(n))
      found = FindVoiceFile(fso, basePath)
      If found <> "" Then
        FindGuide03Voice = found
        Exit Function
      End If
    Next
  Next
End Function

Function FindGuide04Voice(fso, sceneNum, partId)
  Dim roots, names, r, n, basePath, found
  roots = Array("voice/guide_season01/guide04/")

  If partId = "title" Then
    names = Array("guide04_scene_" & sceneNum & "_title")
  ElseIf partId = "close" Then
    names = Array("guide04_scene_" & sceneNum & "_close")
  Else
    names = Array("guide04_scene_" & sceneNum)
  End If

  FindGuide04Voice = ""
  For r = 0 To UBound(roots)
    For n = 0 To UBound(names)
      basePath = Server.MapPath(roots(r) & names(n))
      found = FindVoiceFile(fso, basePath)
      If found <> "" Then
        FindGuide04Voice = found
        Exit Function
      End If
    Next
  Next
End Function

Function FindGuide05Voice(fso, sceneNum, partId)
  Dim roots, names, r, n, basePath, found
  roots = Array("voice/guide_season01/guide05/")

  If partId = "title" Then
    names = Array("guide05_scene_" & sceneNum & "_title")
  ElseIf partId = "close" Then
    names = Array("guide05_scene_" & sceneNum & "_close")
  Else
    names = Array("guide05_scene_" & sceneNum)
  End If

  FindGuide05Voice = ""
  For r = 0 To UBound(roots)
    For n = 0 To UBound(names)
      basePath = Server.MapPath(roots(r) & names(n))
      found = FindVoiceFile(fso, basePath)
      If found <> "" Then
        FindGuide05Voice = found
        Exit Function
      End If
    Next
  Next
End Function

Function FindGuide02Voice(fso, sceneNum, partId)
  Dim roots, names, r, n, basePath, found
  roots = Array("voice/guide_season01/guide02/")

  If partId = "title" Then
    names = Array("guide02_scene_" & sceneNum & "_title")
  ElseIf partId = "close" Then
    names = Array("guide02_scene_" & sceneNum & "_close")
  Else
    names = Array("guide02_scene_" & sceneNum)
  End If

  FindGuide02Voice = ""
  For r = 0 To UBound(roots)
    For n = 0 To UBound(names)
      basePath = Server.MapPath(roots(r) & names(n))
      found = FindVoiceFile(fso, basePath)
      If found <> "" Then
        FindGuide02Voice = found
        Exit Function
      End If
    Next
  Next
End Function

Function FindGuide01Voice(fso, sceneNum, partId)
  Dim roots, names, r, n, basePath, found
  roots = Array( _
    "voice/guide_season01/guide01/", _
    "voice/guide01/" _
  )

  If partId = "title" Then
    names = Array( _
      "guide01_scene_" & sceneNum & "_title", _
      "guide01_scene_" & sceneNum & "_title(1)" _
    )
  ElseIf partId = "close" Then
    names = Array("guide01_scene_" & sceneNum & "_close")
  Else
    ' part=main 또는 part 생략 → guide01_scene_NN.mp4
    names = Array( _
      "guide01_scene_" & sceneNum, _
      "guide01_scene_" & sceneNum & "(2)", _
      "scene" & sceneNum _
    )
  End If

  FindGuide01Voice = ""
  For r = 0 To UBound(roots)
    For n = 0 To UBound(names)
      basePath = Server.MapPath(roots(r) & names(n))
      found = FindVoiceFile(fso, basePath)
      If found <> "" Then
        FindGuide01Voice = found
        Exit Function
      End If
    Next
  Next
End Function
%>
