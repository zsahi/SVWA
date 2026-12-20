Option Explicit
Dim app,p,s,sh
Set app=CreateObject("PowerPoint.Application")
app.AutomationSecurity=3
Set p=app.Presentations.Open("D:\Courses\Web Application Security Testing\Lab Demo Title Images\07-SQL Injection.pptm",-1,0,0)
For Each sh In p.Slides(12).Shapes
 If sh.Type=1 Then WScript.Echo sh.Name & " RGB=" & sh.Fill.ForeColor.RGB
 If sh.HasTextFrame Then
  If sh.TextFrame.HasText Then WScript.Echo sh.Name & " FONT=" & sh.TextFrame.TextRange.Font.Name
 End If
Next
p.Close
