DeclareModule EnableTimeline :: EndDeclareModule
Module EnableTimeline :: EndModule

IncludeFile "../Library/UI-Toolkit.pbi"

Global Window, Timeline, IconClip, IconFx, Track

; Builds a small, distinct icon on the fly so the demo needs no extra asset files.
Procedure ToolIcon(Shape)
	Protected Image = CreateImage(#PB_Any, 22, 22, 32, #PB_Image_Transparent)
	StartDrawing(ImageOutput(Image))
	DrawingMode(#PB_2DDrawing_AlphaBlend)
	Select Shape
		Case 0 : Box(3, 9, 16, 4, RGBA(230, 230, 230, 255)) : Box(9, 3, 4, 16, RGBA(230, 230, 230, 255))
		Case 1 : Box(3, 9, 16, 4, RGBA(230, 230, 230, 255))
		Case 2 : Box(2, 7, 18, 8, RGBA(120, 220, 150, 255))
		Case 3 : Box(1, 4, 20, 14, RGBA(200, 130, 240, 255)) : Box(3, 10, 7, 6, RGBA(40, 44, 55, 255)) : Box(12, 10, 7, 6, RGBA(40, 44, 55, 255))
		Case 4 : LineXY(11, 2, 20, 11, RGBA(230, 230, 230, 255)) : LineXY(20, 11, 11, 20, RGBA(230, 230, 230, 255)) : LineXY(11, 20, 2, 11, RGBA(230, 230, 230, 255)) : LineXY(2, 11, 11, 2, RGBA(230, 230, 230, 255)) : FillArea(11, 11, -1, RGBA(230, 230, 230, 255))
		Case 5 : Box(2, 3, 3, 16, RGBA(230, 230, 230, 255)) : Box(17, 3, 3, 16, RGBA(230, 230, 230, 255)) : Box(7, 10, 8, 2, RGBA(230, 230, 230, 255))
	EndSelect
	StopDrawing()
	ProcedureReturn ImageID(Image)
EndProcedure

Procedure Status(Text.s)
	UITK::SetWindowLabel(Window, "UI Toolkit : timeline — " + Text)
EndProcedure

Procedure AddLine()
	SetGadgetState(Timeline, AddGadgetItem(Timeline, -1, "Line " + Str(CountGadgetItems(Timeline))))
	UITK::EditGadgetItemText(Timeline)
EndProcedure

Procedure RemoveLine()
	RemoveGadgetItem(Timeline, GetGadgetState(Timeline))
EndProcedure

Procedure AddBlock()
	Protected Line = GetGadgetState(Timeline)
	UITK::AddMediaBlock(Timeline, Line, Random(400, 0), Random(120, 20), "Clip " + Str(UITK::CountMediaBlocks(Timeline, Line)), RGB($39, $DA, $8A), IconClip)
EndProcedure

Procedure AddContainer()
	Protected Line = GetGadgetState(Timeline), *Block

	*Block = UITK::AddMediaBlock(Timeline, Line, Random(300, 0), 200, "Group", RGB($EF, $0F, $8E), IconFx)
	If *Block
		UITK::SetMediaBlockAttribute(Timeline, *Block, UITK::#Attribute_MediaBlock_Container, #True)
		UITK::AddMediaBlock(Timeline, Line, 10, 60, "Take 1", RGB($65, $AC, $FF), 0, 0, *Block)
		UITK::AddMediaBlock(Timeline, Line, 110, 70, "Take 2", RGB($65, $AC, $FF), 0, 0, *Block)
	EndIf
EndProcedure

; Keys the selected block at the playhead, cycling through the tracks so one button shows them all.
Procedure AddKey()
	Protected *Block = UITK::SelectedMediaBlock(Timeline), Time, *Row, *Key

	If Not *Block
		Status("select a block first")
		ProcedureReturn
	EndIf

	Time = GetGadgetAttribute(Timeline, UITK::#Attribute_TimeLine_PlayerPosition) - UITK::GetMediaBlockAttribute(Timeline, *Block, UITK::#Attribute_MediaBlock_AbsolutePosition)

	If Time < 0 Or Time > UITK::GetMediaBlockAttribute(Timeline, *Block, UITK::#Attribute_MediaBlock_Duration)
		Status("the playhead is outside that block")
		ProcedureReturn
	EndIf

	; A block that declares its own rows is keyed on them; the others on the six shared tracks.
	If UITK::GetMediaBlockAttribute(Timeline, *Block, UITK::#Attribute_MediaBlock_RowCount)
		*Row = UITK::GetMediaBlockRow(Timeline, *Block, Track % UITK::CountMediaBlockRows(Timeline, *Block))
		*Key = UITK::AddMediaBlockRowKey(Timeline, *Row, Time, Time)
		UITK::SetMediaBlockKeyAttribute(Timeline, *Key, UITK::#Attribute_MediaBlockKey_Shape, Track % 3)
		Status(UITK::GetMediaBlockRowText(Timeline, *Row) + " keyed at " + Str(Time))
	Else
		UITK::AddMediaBlockKey(Timeline, *Block, Track, Time, Time)
		Status(UITK::GetTimeLineTrackName(Timeline, Track) + " keyed at " + Str(Time))
	EndIf
	Track = (Track + 1) % UITK::#__TimeLine_Track_Count
EndProcedure

Procedure ZoomToFit()
	SetGadgetAttribute(Timeline, UITK::#Attribute_TimeLine_Zoom, GetGadgetAttribute(Timeline, UITK::#Attribute_TimeLine_FitZoom))
	SetGadgetAttribute(Timeline, UITK::#Attribute_TimeLine_Scroll, 0)
EndProcedure

; A block with its own named rows: Kind 0 is a camera, 1 a sound, 2 an effect.
Procedure.i AddKindBlock(Line, Position, Duration, Kind, *Parent = 0)
	Protected *Block, *Row, Names.s, Text.s, Color, I, Count

	Select Kind
		Case 0 : Text = "Camera" : Color = RGB($65, $AC, $FF) : Names = "x,y,z,targetX,targetY,targetZ,fov"
		Case 1 : Text = "Sound" : Color = RGB($FF, $0F, $84) : Names = "volume,pitch"
		Case 2 : Text = "Effect" : Color = RGB($FF, $A0, $20) : Names = "tint,amount,uTime"
	EndSelect

	*Block = UITK::AddMediaBlock(Timeline, Line, Position, Duration, Text, Color, 0, 0, *Parent)
	Count = CountString(Names, ",") + 1
	For I = 1 To Count
		*Row = UITK::AddMediaBlockRow(Timeline, *Block, StringField(Names, I, ","), I)
		UITK::AddMediaBlockRowKey(Timeline, *Row, 0, 0)
		UITK::SetMediaBlockKeyAttribute(Timeline, UITK::AddMediaBlockRowKey(Timeline, *Row, Duration / 2 + I * 6, I), UITK::#Attribute_MediaBlockKey_Shape, I % 3)
		UITK::SetMediaBlockKeyAttribute(Timeline, UITK::AddMediaBlockRowKey(Timeline, *Row, Duration, 1), UITK::#Attribute_MediaBlockKey_Shape, UITK::#TimeLine_Key_Held)
	Next

	ProcedureReturn *Block
EndProcedure

Procedure Handler_ToolBar()
	Select GetGadgetState(EventGadget())
		Case 0 : AddLine()
		Case 1 : RemoveLine()
		Case 2 : AddBlock()
		Case 3 : AddContainer()
		Case 4 : AddKey()
		Case 5 : ZoomToFit()
	EndSelect
EndProcedure

Procedure Handler_Timeline()
	Select EventType()
		Case UITK::#EventType_TimeLinePlayerMove
			Status("playhead " + Str(EventData()))

		Case UITK::#EventType_TimeLineBlockSelect
			Status(Str(UITK::CountSelectedMediaBlocks(Timeline)) + " block(s) selected")

		Case UITK::#EventType_TimeLineBlockChange
			Status("blocks changed")

		Case UITK::#EventType_TimeLineBlockEdit
			Status("edit " + UITK::GetMediaBlockText(Timeline, EventData()))

		Case UITK::#EventType_TimeLineFold
			Status("line " + Str(EventData()) + " folded or unfolded")

		Case UITK::#EventType_TimeLineBlockFold
			Status(UITK::GetMediaBlockText(Timeline, EventData()) + " folded or unfolded")

		Case UITK::#EventType_TimeLineLineMove
			Status("line " + Str(EventData()) + " moved to " + Str(GetGadgetState(Timeline)))

		Case UITK::#EventType_TimeLineKeyEdit
			If UITK::GetMediaBlockKeyAttribute(Timeline, EventData(), UITK::#Attribute_MediaBlockKey_Marker)
				Status("edit marker " + UITK::GetMediaBlockKeyText(Timeline, EventData()))
			ElseIf UITK::GetMediaBlockKeyAttribute(Timeline, EventData(), UITK::#Attribute_MediaBlockKey_Row)
				Status("edit " + UITK::GetMediaBlockRowText(Timeline, UITK::GetMediaBlockKeyAttribute(Timeline, EventData(), UITK::#Attribute_MediaBlockKey_Row)) + " key of " + UITK::GetMediaBlockText(Timeline, UITK::GetMediaBlockKeyAttribute(Timeline, EventData(), UITK::#Attribute_MediaBlockKey_Block)))
			Else
				Status("edit " + UITK::GetTimeLineTrackName(Timeline, UITK::GetMediaBlockKeyAttribute(Timeline, EventData(), UITK::#Attribute_MediaBlockKey_Track)) + " key of " + UITK::GetMediaBlockText(Timeline, UITK::GetMediaBlockKeyAttribute(Timeline, EventData(), UITK::#Attribute_MediaBlockKey_Block)))
			EndIf
	EndSelect
EndProcedure

Window = UITK::Window(#PB_Any, 0, 0, 980, 720,"UI Toolkit : timeline — drag the header to scrub, keys to retime them, ctrl+wheel to zoom, shift+wheel to pan", UITK::#DarkMode | UITK::#Window_CloseButton | UITK::#Window_Sizable | UITK::#Window_ScreenCentered)

IconClip = ImageID(UITK::LoadSvgIcon("../Media/undo.svg", 24, RGB($F0, $F0, $F0)))
IconFx = ImageID(UITK::LoadSvgIcon("../Media/redo.svg", 24, RGB($F0, $F0, $F0)))

; #PB_Canvas_Container keeps the gadget list open, so the toolbar below lands inside the
; timeline — in the empty corner above the line list, where it stays clear of the ruler.
Timeline = UITK::TimeLine(#PB_Any, 10, 10, 960, 700, #PB_Canvas_Container)
BindGadgetEvent(Timeline, @Handler_Timeline())

ToolBar = UITK::ToolBar(#PB_Any, 8, 14, 200, 32)
AddGadgetItem(ToolBar, -1, "Add line", ToolIcon(0), 0)
AddGadgetItem(ToolBar, -1, "Remove line", ToolIcon(1), 0)
AddGadgetItem(ToolBar, -1, "Add block", ToolIcon(2), 0)
AddGadgetItem(ToolBar, -1, "Add group", ToolIcon(3), 0)
AddGadgetItem(ToolBar, -1, "Key the selected block at the playhead", ToolIcon(4), 0)
AddGadgetItem(ToolBar, -1, "Zoom to fit", ToolIcon(5), 0)
BindGadgetEvent(ToolBar, @Handler_ToolBar(), #PB_EventType_Change)

CloseGadgetList()

AddGadgetItem(Timeline, -1, "Background")
AddGadgetItem(Timeline, -1, "Characters")
AddGadgetItem(Timeline, -1, "Music")
SetGadgetState(Timeline, 0)

UITK::AddMediaBlock(Timeline, 0, 0, 240, "Establishing shot", RGB($39, $DA, $8A), IconClip)
UITK::AddMediaBlock(Timeline, 0, 260, 180, "Wide", RGB($39, $DA, $8A), IconClip)
UITK::AddMediaBlock(Timeline, 2, 0, 500, "Main theme", RGB($FF, $0F, $84), IconFx)

Define *Group = UITK::AddMediaBlock(Timeline, 1, 40, 300, "Dialogue", RGB($8E, $0F, $EF), IconFx)
UITK::SetMediaBlockAttribute(Timeline, *Group, UITK::#Attribute_MediaBlock_Container, #True)
UITK::AddMediaBlock(Timeline, 1, 20, 90, "Line A", RGB($65, $AC, $FF), 0, 0, *Group)
UITK::AddMediaBlock(Timeline, 1, 140, 120, "Line B", RGB($65, $AC, $FF), 0, 0, *Group)

; Animates nothing, so it gets every one of its line's rows struck through.
UITK::AddMediaBlock(Timeline, 1, 380, 140, "Reaction", RGB($8E, $0F, $EF), IconFx)

; A block declares which tracks it animates, and a line grows a named row per track any of its
; blocks uses. Blocks with no use for a row get it struck through.
UITK::SetTimeLineTrackName(Timeline, UITK::#TimeLine_Track_Opacity, "Fade")

For I = 0 To 5
	UITK::AddMediaBlockKey(Timeline, *Group, UITK::#TimeLine_Track_X, I * 55, I * 12)
Next
UITK::AddMediaBlockKey(Timeline, *Group, UITK::#TimeLine_Track_Opacity, 0, 0)
UITK::AddMediaBlockKey(Timeline, *Group, UITK::#TimeLine_Track_Opacity, 280, 1)

SetGadgetItemAttribute(Timeline, 1, UITK::#Attribute_TimeLine_Folded, #False)

; Blocks can instead declare rows of their own, so two kinds with different attributes share a line.
; The sound starts folded: its keys merge on one strip along its bar until its triangle is clicked.
AddGadgetItem(Timeline, -1, "Shot")
AddKindBlock(3, 0, 260, 0)
UITK::SetMediaBlockAttribute(Timeline, AddKindBlock(3, 280, 220, 1), UITK::#Attribute_MediaBlock_Folded, #True)
SetGadgetItemAttribute(Timeline, 3, UITK::#Attribute_TimeLine_Folded, #False)

; Containers nest, and a child may start before its parent: it is faded where it runs outside.
AddGadgetItem(Timeline, -1, "Effects")
*Group = UITK::AddMediaBlock(Timeline, 4, 120, 300, "Group", RGB($EF, $0F, $8E))
UITK::SetMediaBlockAttribute(Timeline, *Group, UITK::#Attribute_MediaBlock_Container, #True)
Define *Inner = UITK::AddMediaBlock(Timeline, 4, -20, 220, "Inner", RGB($8E, $0F, $EF), 0, 0, *Group)
UITK::SetMediaBlockAttribute(Timeline, *Inner, UITK::#Attribute_MediaBlock_Container, #True)
AddKindBlock(4, 30, 150, 2, *Inner)
SetGadgetItemAttribute(Timeline, 4, UITK::#Attribute_TimeLine_Folded, #False)

; Markers are moments with no length, on a line or on a block; the last time unit is a valid place.
AddGadgetItem(Timeline, -1, "Signals")
SetGadgetItemAttribute(Timeline, 5, UITK::#Attribute_TimeLine_Indent, 1)
UITK::AddTimeLineMarker(Timeline, 5, 0, 120, "door opens")
UITK::AddTimeLineMarker(Timeline, 5, 0, GetGadgetAttribute(Timeline, UITK::#Attribute_TimeLine_Duration), "end", RGB(255, 90, 90))
UITK::AddTimeLineMarker(Timeline, 4, *Inner, 100, "hit")

SetGadgetAttribute(Timeline, UITK::#Attribute_TimeLine_PlayerPosition, 120)
SetGadgetAttribute(Timeline, UITK::#Attribute_TimeLine_FixedDuration, #True)

Repeat
	If WaitWindowEvent() = #PB_Event_CloseWindow
		End
	EndIf
ForEver
; IDE Options = PureBasic 6.41 (Windows - x64)
; CursorPosition = 151
; FirstLine = 3
; Folding = Dg
; EnableXP
; DPIAware