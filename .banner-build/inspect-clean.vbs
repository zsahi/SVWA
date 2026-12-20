Option Explicit
Dim app,p,s,sh
Set app=CreateObject("PowerPoint.Application")
app.AutomationSecurity=3
Set p=app.Presentations.Open("C:\Users\LENOVO\Desktop\netscan\SVWA\.banner-build\SAHI Security - YouTube Banners-clean.pptm",-1,0,0)
WScript.Echo "SIZE " & p.PageSetup.SlideWidth & " x " & p.PageSetup.SlideHeight
For Each s In p.Slides
 WScript.Echo "SLIDE " & s.SlideIndex
 For Each sh In s.Shapes
  WScript.Echo "SHAPE " & sh.Name & " TYPE " & sh.Type & " POS " & sh.Left & "," & sh.Top & "," & sh.Width & "," & sh.Height
  If sh.HasTextFrame Then
   If sh.TextFrame.HasText Then WScript.Echo sh.TextFrame.TextRange.Text
  End If
 Next
Next
p.Close
