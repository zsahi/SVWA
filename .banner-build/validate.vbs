Option Explicit
Dim a,p,s,sh,t,n
Set a=CreateObject("PowerPoint.Application")
a.AutomationSecurity=3
Set p=a.Presentations.Open("C:\Users\LENOVO\Desktop\netscan\SVWA\.banner-build\SAHI Security - YouTube Banners-final.pptm",-1,0,0)
WScript.Echo "SLIDES=" & p.Slides.Count
For Each s In p.Slides
 For Each sh In s.Shapes
  If sh.HasTextFrame Then
   If sh.TextFrame.HasText Then
    Set t=sh.TextFrame.TextRange
    WScript.Echo s.SlideIndex & ":" & sh.Name & " BOUNDS=" & t.BoundLeft & "," & t.BoundTop & "," & t.BoundWidth & "," & t.BoundHeight
    If t.BoundLeft < 190.5 Or t.BoundLeft+t.BoundWidth > 769.5 Or t.BoundTop < 190.875 Or t.BoundTop+t.BoundHeight >349.125 Then WScript.Echo "UNSAFE TEXT " & sh.Name
   End If
  End If
 Next
Next
p.Close
