Option Explicit
Dim app,p,s,sh,i,r,pic,logo,teal,yellow,white,navy,muted,draft,root
root="C:\Users\LENOVO\Desktop\netscan\SVWA\.banner-build\"
draft=root & "SAHI Security - YouTube Banners-v2.pptm"
Set app=CreateObject("PowerPoint.Application")
app.AutomationSecurity=3
Set p=app.Presentations.Open("D:\Courses\Web Application Security Testing\Lab Demo Title Images\07-SQL Injection.pptm",-1,0,0)
p.SaveAs draft,25
WScript.Echo "Copied source"
For i=p.Slides.Count To 1 Step -1
 p.Slides(i).Delete
Next
WScript.Echo "Cleared copied slides"
p.PageSetup.SlideWidth=960
p.PageSetup.SlideHeight=540
teal=RGB(15,124,124)
yellow=RGB(255,214,59)
white=RGB(249,252,249)
navy=RGB(10,31,41)
muted=RGB(197,234,228)
Set s=p.Slides.Add(1,12)
s.Name="01 Desktop - upload master"
s.DisplayMasterShapes=0
s.FollowMasterBackground=0
s.Background.Fill.Solid
s.Background.Fill.ForeColor.RGB=teal
Rect s,"Yellow brand field",0,0,310,540,yellow
Rect s,"Deep teal outer field",840,0,120,540,RGB(12,107,109)
' Native geometric detail only outside central safe text area.
Line s,"Circuit left 1",34,250,85,250,RGB(191,158,35),1.5
Line s,"Circuit left 2",85,250,104,270,RGB(191,158,35),1.5
Line s,"Circuit left 3",104,270,157,270,RGB(191,158,35),1.5
Ring s,"Circuit node left",153,266,8,RGB(191,158,35)
Line s,"Circuit right 1",807,246,854,246,RGB(68,160,157),1.5
Line s,"Circuit right 2",854,246,875,226,RGB(68,160,157),1.5
Line s,"Circuit right 3",875,226,928,226,RGB(68,160,157),1.5
Ring s,"Circuit node right",924,222,8,RGB(68,160,157)
Line s,"Circuit lower 1",813,291,864,291,RGB(68,160,157),1.5
Line s,"Circuit lower 2",864,291,886,314,RGB(68,160,157),1.5
Line s,"Circuit lower 3",886,314,934,314,RGB(68,160,157),1.5
' Supplied shield symbol cropped from original transparent logo.
Set logo=s.Shapes.AddPicture(root & "logo.png",0,-1,212,220,194,81)
logo.Name="Original SAHI shield - replaceable picture"
logo.PictureFormat.CropLeft=12
logo.PictureFormat.CropRight=126.5
logo.PictureFormat.CropTop=5.5
logo.PictureFormat.CropBottom=6
logo.LockAspectRatio=-1
logo.Height=82
logo.Left=218
logo.Top=220
Txt s,"Title", "SAHI SECURITY",329,209,435,44,34,white,True,1
Txt s,"Subtitle", "Web Application Security",331,254,420,25,18.5,white,False,1
Txt s,"Topics", "Bug Bounty & Practical Labs",331,282,420,23,16.5,yellow,True,1
Txt s,"Host", "Learn with Zeeshan Akram",331,316,420,18,12.5,white,False,1
Txt s,"Language", "TUTORIALS IN URDU",331,339,420,15,9.5,muted,True,1
' Keep the lowest essential text above the mobile safe boundary.
s.Shapes("Language").Top=337
Txt s,"Website", "sahi-sec.com",209,312,90,17,11,navy,True,2
AddNotes s,"Desktop composition. Export the complete slide at 2560 x 1440 pixels and upload that image to YouTube. Essential content stays in the centered mobile safe area. Mobile and desktop crops are previews, not upload files. Edit text boxes and colored shapes directly. The shield is the supplied logo image. Existing VBA is preserved from the source deck but was not executed. Palette: teal #0F7C7C, yellow #FFD63B. Source: supplied banner and thumbnail deck. YouTube specifications: https://support.google.com/youtube/answer/10456525?hl=en"
WScript.Echo "Built desktop"
Set s=p.Slides.Add(2,12)
s.Name="02 Mobile focus - upload master"
s.DisplayMasterShapes=0
s.FollowMasterBackground=0
s.Background.Fill.Solid
s.Background.Fill.ForeColor.RGB=teal
Rect s,"Upper teal field",0,0,960,185,RGB(13,112,114)
Rect s,"Lower teal field",0,357,960,183,RGB(13,112,114)
Rect s,"Yellow topic strip",0,272,960,30,yellow
Txt s,"Title", "SAHI SECURITY",208,205,544,45,36,white,True,2
Txt s,"Subtitle", "Web Application Security & Bug Bounty",206,249,548,21,15,white,False,2
Txt s,"Topics", "PRACTICAL LABS IN URDU",210,277,540,20,14,navy,True,2
Txt s,"Host", "Learn with Zeeshan Akram",210,311,540,20,13.5,white,False,2
Txt s,"Website and experience", "10+ years of experience     /     sahi-sec.com",210,336,540,16,10.5,muted,False,2
' Quiet brackets remain outside the mobile safe area.
Line s,"Left bracket top",117,224,158,224,RGB(59,153,151),2
Line s,"Left bracket side",117,224,117,318,RGB(59,153,151),2
Line s,"Left bracket bottom",117,318,158,318,RGB(59,153,151),2
Line s,"Right bracket top",802,224,843,224,RGB(59,153,151),2
Line s,"Right bracket side",843,224,843,318,RGB(59,153,151),2
Line s,"Right bracket bottom",802,318,843,318,RGB(59,153,151),2
AddNotes s,"Mobile-focused alternative. Export the complete slide at 2560 x 1440 pixels and upload that image to YouTube. The centered layout is designed to remain readable in the mobile crop. YouTube uses one uploaded image across devices, so choose either slide as your channel banner. All visible elements on this slide are editable PowerPoint shapes or text. 10+ years of experience is retained from the supplied original banner. Safe area at this 960 x 540 slide size is approximately x=190.5 to 769.5, y=190.9 to 349.1. Keep important text inside it. Sources: supplied banner, thumbnail and https://support.google.com/youtube/answer/10456525?hl=en"
WScript.Echo "Built mobile"
p.Save
For i=1 To 2
 p.Slides(i).Export root & "banner-" & i & ".png","PNG",2560,1440
Next
p.Close
WScript.Echo "SAVED " & draft
Sub Rect(sl,n,x,y,w,h,c)
 Dim a
 Set a=sl.Shapes.AddShape(1,x,y,w,h)
 a.Name=n
 a.Fill.Solid
 a.Fill.ForeColor.RGB=c
 a.Line.Visible=0
End Sub
Sub Txt(sl,n,t,x,y,w,h,sz,c,b,align)
 Dim a
 Set a=sl.Shapes.AddTextbox(1,x,y,w,h)
 a.Name=n
 With a.TextFrame
  .MarginLeft=0
  .MarginRight=0
  .MarginTop=0
  .MarginBottom=0
  .WordWrap=0
  .AutoSize=0
  .TextRange.Text=t
  .TextRange.Font.Name="Arial"
  .TextRange.Font.Size=sz
  .TextRange.Font.Bold=b
  .TextRange.Font.Color.RGB=c
  .TextRange.ParagraphFormat.Alignment=align
  .TextRange.ParagraphFormat.SpaceBefore=0
  .TextRange.ParagraphFormat.SpaceAfter=0
 End With
End Sub
Sub Line(sl,n,x1,y1,x2,y2,c,w)
 Dim a
 Set a=sl.Shapes.AddLine(x1,y1,x2,y2)
 a.Name=n
 a.Line.ForeColor.RGB=c
 a.Line.Weight=w
End Sub
Sub Ring(sl,n,x,y,d,c)
 Dim a
 Set a=sl.Shapes.AddShape(9,x,y,d,d)
 a.Name=n
 a.Fill.Visible=0
 a.Line.ForeColor.RGB=c
 a.Line.Weight=1.5
End Sub
Sub AddNotes(sl,t)
 sl.NotesPage.Shapes.Placeholders(2).TextFrame.TextRange.Text=t
End Sub
