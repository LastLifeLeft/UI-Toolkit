EnableExplicit

IncludeFile "../Library/UI-Toolkit.pbi"

#Group_Count = 8
#State_Count = 4
#Slot_Window = #Group_Count * #State_Count		; the three colours that have no states
#Slot_Count = #Slot_Window + 3

#Grid_LabelWidth = 90
#Grid_CellWidth = 82
#Grid_RowHeight = 26
#Grid_HeaderHeight = 22
#Grid_WindowTop = #Grid_HeaderHeight + #Group_Count * #Grid_RowHeight + 8
#Grid_Width = #Grid_LabelWidth + #State_Count * #Grid_CellWidth
#Grid_Height = #Grid_WindowTop + #Grid_HeaderHeight + #Grid_RowHeight

#Preview_Width = 650
#Preview_Height = 520

Structure Slot
	Name.s
	Label.s
	Offset.i	; into UITK::Theme
	X.i
	Y.i
EndStructure

Global Dim Slots.Slot(#Slot_Count - 1)
Global Dim GroupName.s(#Group_Count - 1)
Global Dim GroupUse.s(#Group_Count - 1)
Global Dim StateName.s(#State_Count - 1)

Global Working.UITK::Theme		; what is being edited
Global Reference.UITK::Theme	; what "Revert" goes back to: the base, or the file as opened
Global Shown.UITK::Theme		; what the preview is built from: Working, plus the located slot

Global Editor, Preview, PreviewMenu
Global Grid, Picker, HexField, NameLabel, UseLabel, RadiusBar, LocateToggle, PasteButton
Global Selected, Clipboard, HasClipboard, Unsaved, FilePath.s
Global Dirty, LastBuild.q, BuildTime.q, BuildCount
Global GridFont = LoadFont(#PB_Any, "Segoe UI", 9)
Global Dim ToolImage(3)

;{ Theme model
Procedure SetSlot(Index, Group.s, Field.s, Label.s, Offset, X, Y)
	Slots(Index)\Name = Field
	Slots(Index)\Label = Label
	Slots(Index)\Offset = Offset
	Slots(Index)\X = X
	Slots(Index)\Y = Y
EndProcedure

Procedure InitSlots()
	Protected Group, State, Offset, Field.s

	StateName(0) = "Cold" : StateName(1) = "Warm" : StateName(2) = "Hot" : StateName(3) = "Disabled"

	For Group = 0 To #Group_Count - 1
		Select Group
			Case 0 : Field = "BackColor"  : Offset = OffsetOf(UITK::Theme\BackColor)  : GroupName(Group) = "Back"      : GroupUse(Group) = "Button, Combo, PropertyBox, Radio, ToolBar, tooltips"
			Case 1 : Field = "FrontColor" : Offset = OffsetOf(UITK::Theme\FrontColor) : GroupName(Group) = "Front"     : GroupUse(Group) = "CheckBox, PropertyBox, Radio, ScrollBar, Toggle"
			Case 2 : Field = "ShadeColor" : Offset = OffsetOf(UITK::Theme\ShadeColor) : GroupName(Group) = "Shade"     : GroupUse(Group) = "Lists, Tree, Tab, String, bars, Container"
			Case 3 : Field = "TextColor"  : Offset = OffsetOf(UITK::Theme\TextColor)  : GroupName(Group) = "Text"      : GroupUse(Group) = "Text everywhere"
			Case 4 : Field = "LineColor"  : Offset = OffsetOf(UITK::Theme\LineColor)  : GroupName(Group) = "Line"      : GroupUse(Group) = "Borders and separators"
			Case 5 : Field = "Special1"   : Offset = OffsetOf(UITK::Theme\Special1)   : GroupName(Group) = "Special 1" : GroupUse(Group) = "TimeLine, Sequencer (not in this preview)"
			Case 6 : Field = "Special2"   : Offset = OffsetOf(UITK::Theme\Special2)   : GroupName(Group) = "Special 2" : GroupUse(Group) = "Toggle"
			Case 7 : Field = "Special3"   : Offset = OffsetOf(UITK::Theme\Special3)   : GroupName(Group) = "Special 3" : GroupUse(Group) = "ProgressBar, Tab, TrackBar"
		EndSelect

		For State = 0 To #State_Count - 1
			SetSlot(Group * #State_Count + State, GroupName(Group), Field + "[UITK::#" + StateName(State) + "]", GroupName(Group) + " · " + StateName(State),
			        Offset + State * SizeOf(Long), #Grid_LabelWidth + State * #Grid_CellWidth, #Grid_HeaderHeight + Group * #Grid_RowHeight)
		Next
	Next

	SetSlot(#Slot_Window,     "", "WindowColor", "Window background", OffsetOf(UITK::Theme\WindowColor), #Grid_LabelWidth,                       #Grid_WindowTop + #Grid_HeaderHeight)
	SetSlot(#Slot_Window + 1, "", "WindowTitle", "Title bar",         OffsetOf(UITK::Theme\WindowTitle), #Grid_LabelWidth + #Grid_CellWidth,     #Grid_WindowTop + #Grid_HeaderHeight)
	SetSlot(#Slot_Window + 2, "", "Highlight",   "Highlight",         OffsetOf(UITK::Theme\Highlight),   #Grid_LabelWidth + #Grid_CellWidth * 2, #Grid_WindowTop + #Grid_HeaderHeight)
EndProcedure

Procedure SlotColor(*Theme.UITK::Theme, Index)
	ProcedureReturn PeekL(*Theme + Slots(Index)\Offset)
EndProcedure

Procedure.s HexColor(Color)
	ProcedureReturn "#" + RSet(Hex(Red(Color)), 2, "0") + RSet(Hex(Green(Color)), 2, "0") + RSet(Hex(Blue(Color)), 2, "0")
EndProcedure

Procedure BuiltInTheme(Dark, *Theme.UITK::Theme)
	Protected *Previous = UITK::GetCurrentTheme()

	UITK::SetDarkMode(Dark)
	CopyStructure(UITK::GetCurrentTheme(), *Theme, UITK::Theme)
	UITK::SetCurrentTheme(*Previous)
EndProcedure

Procedure.s ThemeName(Path.s)
	Protected Source.s = GetFilePart(Path, #PB_FileSystem_NoExtension), Result.s, Index, Char.s

	For Index = 1 To Len(Source)
		Char = Mid(Source, Index, 1)
		If FindString("abcdefghijklmnopqrstuvwxyz0123456789_", LCase(Char))
			Result + Char
		EndIf
	Next

	If Result = "" Or FindString("0123456789", Left(Result, 1))
		Result = "Theme" + Result
	EndIf

	ProcedureReturn Result
EndProcedure

Procedure.s ThemeCode(Name.s)
	Protected Result.s, Index

	Result = "; UITK theme. Include after UI-Toolkit.pbi, then call UITK::SetCurrentTheme(@" + Name + ") before opening windows." + #CRLF$
	Result + "Global " + Name + ".UITK::Theme" + #CRLF$ + #CRLF$
	Result + "With " + Name + #CRLF$

	For Index = 0 To #Slot_Count - 1
		Result + #TAB$ + "\" + Slots(Index)\Name + " = $" + RSet(Hex(SlotColor(@Working, Index), #PB_Long), 8, "0") + #CRLF$
	Next

	Result + #TAB$ + "\CornerRadius = " + Str(Working\CornerRadius) + #CRLF$
	Result + "EndWith" + #CRLF$

	ProcedureReturn Result
EndProcedure

Procedure LoadTheme(Path.s, *Theme.UITK::Theme)
	Protected File = ReadFile(#PB_Any, Path), Line.s, Field.s, Value.s, Index, Found

	If File = 0
		ProcedureReturn #False
	EndIf

	BuiltInTheme(#False, *Theme)
	ReadStringFormat(File)

	While Not Eof(File)
		Line = Trim(ReplaceString(ReadString(File), #TAB$, " "))
		If Left(Line, 1) <> "\" Or FindString(Line, "=") = 0
			Continue
		EndIf

		Field = Trim(Mid(StringField(Line, 1, "="), 2))
		Value = Trim(StringField(Line, 2, "="))

		If LCase(Field) = "cornerradius"
			*Theme\CornerRadius = Val(Value)
			Continue
		EndIf

		For Index = 0 To #Slot_Count - 1
			If LCase(Field) = LCase(Slots(Index)\Name)
				PokeL(*Theme + Slots(Index)\Offset, Val(Value))
				Found + 1
				Break
			EndIf
		Next
	Wend

	CloseFile(File)
	ProcedureReturn Bool(Found > 0)
EndProcedure
;}

;{ Preview
Procedure ToolIcon(Color, Round)
	Protected Image = CreateImage(#PB_Any, 18, 18, 32, #PB_Image_Transparent)

	StartDrawing(ImageOutput(Image))
	DrawingMode(#PB_2DDrawing_AlphaBlend)
	If Round
		Circle(9, 9, 7, Color)
	Else
		Box(3, 3, 12, 12, Color)
	EndIf
	StopDrawing()

	ProcedureReturn Image
EndProcedure

Procedure BuildPreview()
	Protected OldWindow = Preview, OldMenu = PreviewMenu, X, Y, Gadget, Index, Start.q = ElapsedMilliseconds(), Disable = 1, Library
	Protected Group.s

	CopyStructure(@Working, @Shown, UITK::Theme)
	If GetGadgetState(LocateToggle)
		PokeL(@Shown + Slots(Selected)\Offset, RGBA(255, 0, 255, 255))
	EndIf
	UITK::SetCurrentTheme(@Shown)

	If IsWindow(OldWindow)
		X = WindowX(OldWindow)
		Y = WindowY(OldWindow)
	Else
		X = WindowX(Editor) + WindowWidth(Editor) + 12
		Y = WindowY(Editor)
	EndIf

	BuildCount + 1
	Group = "Preview" + Str(BuildCount)	; radio groups are global, and the old window is still open

	Preview = UITK::Window(#PB_Any, X, Y, #Preview_Width, #Preview_Height, "Theme preview", UITK::#Window_CloseButton | UITK::#Window_Invisible, WindowID(Editor))

	PreviewMenu = UITK::FlatMenu()
	UITK::AddFlatMenuItem(PreviewMenu, 0, -1, "New")
	UITK::AddFlatMenuItem(PreviewMenu, 1, -1, "Open...")
	UITK::AddFlatMenuSeparator(PreviewMenu, -1)
	UITK::AddFlatMenuItem(PreviewMenu, 2, -1, "Quit")
	UITK::AddWindowMenu(Preview, PreviewMenu, "Menu")

	UITK::OpenWindowGadgetList(Preview)

	; Column 1
	UITK::Button(#PB_Any, 16, 16, 186, 30, "Button")
	UITK::Button(#PB_Any, 16, 54, 186, 30, "Bordered button", UITK::#Border)
	Gadget = UITK::Button(#PB_Any, 16, 92, 186, 30, "Pressed toggle button", UITK::#Button_Toggle)
	SetGadgetState(Gadget, #True)
	Gadget = UITK::Button(#PB_Any, 16, 130, 186, 30, "Disabled button", UITK::#Border)
	UITK::Disable(Gadget, #True)
	Gadget = UITK::Toggle(#PB_Any, 16, 170, 186, 28, "Toggle on")
	SetGadgetState(Gadget, #True)
	UITK::Toggle(#PB_Any, 16, 202, 186, 28, "Toggle off")
	Gadget = UITK::CheckBox(#PB_Any, 16, 238, 186, 26, "Checked")
	SetGadgetState(Gadget, #True)
	Gadget = UITK::CheckBox(#PB_Any, 16, 266, 186, 26, "Disabled")
	UITK::Disable(Gadget, #True)
	Gadget = UITK::Radio(#PB_Any, 16, 300, 186, 26, "Radio one", Group)
	SetGadgetState(Gadget, #True)
	UITK::Radio(#PB_Any, 16, 328, 186, 26, "Radio two", Group)
	UITK::String(#PB_Any, 16, 364, 186, 24, "Editable text", UITK::#Border)
	Gadget = UITK::Combo(#PB_Any, 16, 398, 186, 30, UITK::#Border)
	For Index = 1 To 5
		AddGadgetItem(Gadget, -1, "Combo item " + Str(Index))
	Next
	SetGadgetState(Gadget, 0)

	; Column 2
	Gadget = UITK::VerticalList(#PB_Any, 218, 16, 200, 190, UITK::#Border)
	For Index = 1 To 14
		AddGadgetItem(Gadget, -1, "List item " + Str(Index))
	Next
	SetGadgetState(Gadget, 2)

	Gadget = UITK::Tree(#PB_Any, 218, 218, 200, 210, UITK::#Border)
	For Index = 1 To 4
		AddGadgetItem(Gadget, -1, "Node " + Str(Index), 0, 0)
		AddGadgetItem(Gadget, -1, "Child A", 0, 1)
		AddGadgetItem(Gadget, -1, "Child B", 0, 1)
	Next
	SetGadgetState(Gadget, 1)

	; Column 3
	Gadget = UITK::Tab(#PB_Any, 434, 16, 200, 34)
	AddGadgetItem(Gadget, -1, "First")
	AddGadgetItem(Gadget, -1, "Next")
	AddGadgetItem(Gadget, -1, "Last")

	Gadget = UITK::ToolBar(#PB_Any, 434, 62, 200, 32, UITK::#Border)
	AddGadgetItem(Gadget, -1, "New", ImageID(ToolImage(0)))
	AddGadgetItem(Gadget, -1, "Open", ImageID(ToolImage(1)))
	AddGadgetItem(Gadget, -1, "", 0, UITK::#ToolBar_Separator)
	AddGadgetItem(Gadget, -1, "Grid", ImageID(ToolImage(2)), UITK::#ToolBar_Toggle)
	AddGadgetItem(Gadget, -1, "Snap", ImageID(ToolImage(3)), UITK::#ToolBar_Toggle)
	SetGadgetItemState(Gadget, 3, #True)

	Gadget = UITK::PropertyBox(#PB_Any, 434, 106, 200, 190, UITK::#Border)
	AddGadgetItem(Gadget, -1, "Properties", 0, UITK::#PropertyBox_Title)
	AddGadgetItem(Gadget, -1, "Name", 0, UITK::#PropertyBox_Text)
	SetGadgetItemText(Gadget, 1, "Player", 1)
	AddGadgetItem(Gadget, -1, "Health", 0, UITK::#PropertyBox_TextNumerical)
	SetGadgetItemText(Gadget, 2, "100", 1)
	AddGadgetItem(Gadget, -1, "Mode", 0, UITK::#PropertyBox_Combo)
	SetGadgetItemText(Gadget, 3, "Easy" + #LF$ + "Hard", 1)
	SetGadgetItemState(Gadget, 3, 0)
	AddGadgetItem(Gadget, -1, "Visible", 0, UITK::#PropertyBox_CheckBox)
	SetGadgetItemState(Gadget, 4, #True)

	UITK::Container(#PB_Any, 434, 308, 200, 120, UITK::#Border)
	UITK::Label(#PB_Any, 10, 10, 180, 20, "Inside a container")
	UITK::Button(#PB_Any, 10, 40, 120, 30, "Button")
	CloseGadgetList()

	; Bottom
	Gadget = UITK::TrackBar(#PB_Any, 16, 442, 300, 40, 0, 100, UITK::#TrackBar_ShowState)
	SetGadgetState(Gadget, 40)
	Gadget = UITK::ProgressBar(#PB_Any, 334, 450, 300, 14, 0, 100)
	SetGadgetState(Gadget, 65)
	UITK::ScrollBar(#PB_Any, 334, 478, 300, 16, 0, 100, 30)
	UITK::Label(#PB_Any, 16, 492, 300, 20, "A label on the window background")

	CloseGadgetList()
	UseGadgetList(WindowID(Editor))

	CompilerIf #PB_Compiler_OS = #PB_OS_Windows
		Library = OpenLibrary(#PB_Any, "dwmapi.dll")
		If Library
			CallFunction(Library, "DwmSetWindowAttribute", WindowID(Preview), 3, @Disable, SizeOf(Long))
			If IsWindow(OldWindow)
				CallFunction(Library, "DwmSetWindowAttribute", WindowID(OldWindow), 3, @Disable, SizeOf(Long))
			EndIf
			CloseLibrary(Library)
		EndIf
	CompilerEndIf

	HideWindow(Preview, #False, #PB_Window_NoActivate)

	If IsWindow(OldWindow)
		CloseWindow(OldWindow)
	EndIf
	If OldMenu
		UITK::FreeFlatMenu(OldMenu)	; after its window, so the old title bar never shows without it
	EndIf

	Dirty = #False
	LastBuild = ElapsedMilliseconds()
	BuildTime = LastBuild - Start
EndProcedure

Procedure Timer_Rebuild()
	; a colour drag asks for a rebuild on every mouse move: never spend more than a third of the time building
	If Dirty And ElapsedMilliseconds() - LastBuild >= BuildTime * 2 + 40
		BuildPreview()
	EndIf
EndProcedure
;}

;{ Editor
Procedure DrawGrid()
	Protected Index, Group, State, Color, X, Y, Dark.UITK::Theme
	Protected Text = RGBA(230, 230, 230, 255), Faint = RGBA(140, 140, 140, 255), Back
	
	BuiltInTheme(#True, @Dark)	; the editor itself always wears the dark theme
	Back = Dark\WindowColor

	StartVectorDrawing(CanvasVectorOutput(Grid))
	ScaleCoordinates(DesktopResolutionX(), DesktopResolutionY())
	VectorFont(FontID(GridFont), 12)

	AddPathBox(0, 0, #Grid_Width, #Grid_Height)
	VectorSourceColor(Back)
	FillPath()

	VectorSourceColor(Faint)
	For State = 0 To #State_Count - 1
		MovePathCursor(#Grid_LabelWidth + State * #Grid_CellWidth + 4, 2)
		DrawVectorText(StateName(State))
	Next
	MovePathCursor(#Grid_LabelWidth + 4, #Grid_WindowTop + 2)
	DrawVectorText("Window")
	MovePathCursor(#Grid_LabelWidth + #Grid_CellWidth + 4, #Grid_WindowTop + 2)
	DrawVectorText("Title bar")
	MovePathCursor(#Grid_LabelWidth + #Grid_CellWidth * 2 + 4, #Grid_WindowTop + 2)
	DrawVectorText("Highlight")

	VectorSourceColor(Text)
	For Group = 0 To #Group_Count - 1
		MovePathCursor(0, #Grid_HeaderHeight + Group * #Grid_RowHeight + 5)
		DrawVectorText(GroupName(Group))
	Next
	MovePathCursor(0, #Grid_WindowTop + #Grid_HeaderHeight + 5)
	DrawVectorText("Surfaces")

	For Index = 0 To #Slot_Count - 1
		X = Slots(Index)\X
		Y = Slots(Index)\Y
		Color = SlotColor(@Working, Index)

		AddPathBox(X + 3, Y + 3, #Grid_CellWidth - 6, #Grid_RowHeight - 6)
		If Alpha(Color)
			VectorSourceColor(Color)
			FillPath(#PB_Path_Preserve)
			VectorSourceColor(Back)
			StrokePath(1)
		Else
			VectorSourceColor(Faint)
			DotPath(1, 4)
			MovePathCursor(X + 20, Y + 5)
			DrawVectorText("unset")
		EndIf

		If Index = Selected
			AddPathBox(X + 1, Y + 1, #Grid_CellWidth - 2, #Grid_RowHeight - 2)
			VectorSourceColor(RGBA(255, 255, 255, 255))
			StrokePath(2)
		EndIf
	Next

	StopVectorDrawing()
EndProcedure

Procedure UpdateTitle()
	Protected Title.s = "Theme editor - "

	If FilePath
		Title + GetFilePart(FilePath)
	Else
		Title + "untitled"
	EndIf
	If Unsaved
		Title + " *"
	EndIf

	UITK::SetWindowLabel(Editor, Title)
EndProcedure

Procedure ShowSelection(UpdateHex = #True, UpdatePicker = #True)
	Protected Color = SlotColor(@Working, Selected)

	DrawGrid()
	SetGadgetText(NameLabel, Slots(Selected)\Label)

	If Selected < #Slot_Window
		SetGadgetText(UseLabel, "Used by: " + GroupUse(Selected / #State_Count))
	ElseIf Selected = #Slot_Window + 2
		SetGadgetText(UseLabel, "Used by: ColorPicker, Toggle, TrackBar")
	Else
		SetGadgetText(UseLabel, "")
	EndIf

	If UpdateHex
		SetGadgetText(HexField, HexColor(Color))
	EndIf
	If UpdatePicker
		SetGadgetState(Picker, Color & $FFFFFF)
	EndIf
EndProcedure

Procedure Changed()
	Unsaved = #True
	Dirty = #True
	UpdateTitle()
EndProcedure

Procedure SetSelectedColor(Color, UpdateHex = #True, UpdatePicker = #True)
	If SlotColor(@Working, Selected) <> Color
		PokeL(@Working + Slots(Selected)\Offset, Color)
		Changed()
		ShowSelection(UpdateHex, UpdatePicker)
	EndIf
EndProcedure

Procedure Handler_Grid()
	Protected X = GetGadgetAttribute(Grid, #PB_Canvas_MouseX) / DesktopResolutionX()
	Protected Y = GetGadgetAttribute(Grid, #PB_Canvas_MouseY) / DesktopResolutionY()
	Protected Index

	For Index = 0 To #Slot_Count - 1
		If X >= Slots(Index)\X And X < Slots(Index)\X + #Grid_CellWidth And Y >= Slots(Index)\Y And Y < Slots(Index)\Y + #Grid_RowHeight
			Selected = Index
			ShowSelection()
			If GetGadgetState(LocateToggle)
				Dirty = #True
			EndIf
			Break
		EndIf
	Next
EndProcedure

Procedure Handler_Picker()
	Protected Color = GetGadgetState(Picker)
	SetSelectedColor(RGBA(Red(Color), Green(Color), Blue(Color), 255), #True, #False)
EndProcedure

Procedure Handler_Hex()
	Protected Text.s = LTrim(Trim(GetGadgetText(HexField)), "#"), Index, Value

	If Len(Text) <> 6
		ProcedureReturn
	EndIf
	For Index = 1 To 6
		If FindString("0123456789ABCDEF", UCase(Mid(Text, Index, 1))) = 0
			ProcedureReturn
		EndIf
	Next

	Value = Val("$" + Text)
	SetSelectedColor(RGBA((Value >> 16) & $FF, (Value >> 8) & $FF, Value & $FF, 255), #False, #True)
EndProcedure

Procedure Handler_Radius()
	If Working\CornerRadius <> GetGadgetState(RadiusBar)
		Working\CornerRadius = GetGadgetState(RadiusBar)
		Changed()
	EndIf
EndProcedure

Procedure Handler_Locate()
	Dirty = #True
EndProcedure

Procedure Handler_Revert()
	SetSelectedColor(SlotColor(@Reference, Selected))
EndProcedure

Procedure Handler_Copy()
	Clipboard = SlotColor(@Working, Selected)
	HasClipboard = #True
	UITK::Disable(PasteButton, #False)
EndProcedure

Procedure Handler_Paste()
	If HasClipboard
		SetSelectedColor(Clipboard)
	EndIf
EndProcedure

Procedure ConfirmDiscard()
	If Unsaved
		ProcedureReturn Bool(MessageRequester("Theme editor", "Discard the unsaved changes?", #PB_MessageRequester_YesNo) = #PB_MessageRequester_Yes)
	EndIf
	ProcedureReturn #True
EndProcedure

Procedure AdoptTheme(Path.s)	; Working was just replaced
	CopyStructure(@Working, @Reference, UITK::Theme)
	FilePath = Path
	Unsaved = #False
	Dirty = #True
	SetGadgetState(RadiusBar, Working\CornerRadius)
	UpdateTitle()
	ShowSelection()
EndProcedure

Procedure Handler_Light()
	If ConfirmDiscard()
		BuiltInTheme(#False, @Working)
		AdoptTheme("")
	EndIf
EndProcedure

Procedure Handler_Dark()
	If ConfirmDiscard()
		BuiltInTheme(#True, @Working)
		AdoptTheme("")
	EndIf
EndProcedure

Procedure Handler_Open()
	Protected Path.s, Loaded.UITK::Theme

	If ConfirmDiscard()
		Path = OpenFileRequester("Open a theme", FilePath, "UITK theme (*.pbi)|*.pbi", 0)
		If Path
			If LoadTheme(Path, @Loaded)
				CopyStructure(@Loaded, @Working, UITK::Theme)
				AdoptTheme(Path)
			Else
				MessageRequester("Theme editor", "No theme colours found in " + GetFilePart(Path))
			EndIf
		EndIf
	EndIf
EndProcedure

Procedure Handler_Save()
	Protected Path.s = FilePath, File

	If Path = ""
		Path = "MyTheme.pbi"
	EndIf
	Path = SaveFileRequester("Save the theme", Path, "UITK theme (*.pbi)|*.pbi", 0)
	If Path = ""
		ProcedureReturn
	EndIf
	If GetExtensionPart(Path) = ""
		Path + ".pbi"
	EndIf
	If Path <> FilePath And FileSize(Path) >= 0
		If MessageRequester("Theme editor", "Replace " + GetFilePart(Path) + "?", #PB_MessageRequester_YesNo) <> #PB_MessageRequester_Yes
			ProcedureReturn
		EndIf
	EndIf

	File = CreateFile(#PB_Any, Path)
	If File
		WriteStringFormat(File, #PB_UTF8)
		WriteString(File, ThemeCode(ThemeName(Path)), #PB_UTF8)
		CloseFile(File)
		FilePath = Path
		Unsaved = #False
		CopyStructure(@Working, @Reference, UITK::Theme)
		UpdateTitle()
	Else
		MessageRequester("Theme editor", "Could not write " + Path)
	EndIf
EndProcedure

Procedure Handler_CopyCode()
	Protected Name.s = "MyTheme"

	If FilePath
		Name = ThemeName(FilePath)
	EndIf
	SetClipboardText(ThemeCode(Name))
EndProcedure

Procedure OpenEditor()
	Protected Index, Width = #Grid_Width + 32, Height = #Grid_Height + 392, Top = #Grid_Height + 56, Gadget

	InitSlots()
	ToolImage(0) = ToolIcon(RGBA(120, 200, 255, 255), #False)
	ToolImage(1) = ToolIcon(RGBA(255, 210, 100, 255), #True)
	ToolImage(2) = ToolIcon(RGBA(200, 180, 255, 255), #False)
	ToolImage(3) = ToolIcon(RGBA(180, 255, 220, 255), #True)

	ExamineDesktops()
	Editor = UITK::Window(#PB_Any, (DesktopUnscaledX(DesktopWidth(0)) - Width - #Preview_Width - 12) / 2, (DesktopUnscaledY(DesktopHeight(0)) - Height - 30) / 2, Width, Height, "Theme editor",
	                      UITK::#DarkMode | UITK::#Window_CloseButton | UITK::#Window_MinimizeButton | UITK::#Window_Invisible)
	UITK::OpenWindowGadgetList(Editor)

	Gadget = UITK::Button(#PB_Any, 16, 12, 74, 28, "Light", UITK::#Border)
	BindGadgetEvent(Gadget, @Handler_Light(), #PB_EventType_Change)
	Gadget = UITK::Button(#PB_Any, 96, 12, 74, 28, "Dark", UITK::#Border)
	BindGadgetEvent(Gadget, @Handler_Dark(), #PB_EventType_Change)
	Gadget = UITK::Button(#PB_Any, 188, 12, 70, 28, "Open...", UITK::#Border)
	BindGadgetEvent(Gadget, @Handler_Open(), #PB_EventType_Change)
	Gadget = UITK::Button(#PB_Any, 264, 12, 70, 28, "Save...", UITK::#Border)
	BindGadgetEvent(Gadget, @Handler_Save(), #PB_EventType_Change)
	Gadget = UITK::Button(#PB_Any, 340, 12, 94, 28, "Copy code", UITK::#Border)
	BindGadgetEvent(Gadget, @Handler_CopyCode(), #PB_EventType_Change)

	Grid = CanvasGadget(#PB_Any, 16, 52, #Grid_Width, #Grid_Height)
	BindGadgetEvent(Grid, @Handler_Grid(), #PB_EventType_LeftButtonDown)

	NameLabel = UITK::Label(#PB_Any, 16, Top, Width - 32, 22, "", UITK::#HAlignLeft)
	UseLabel = UITK::Label(#PB_Any, 16, Top + 22, Width - 32, 20, "", UITK::#HAlignLeft)

	Picker = UITK::ColorPicker(#PB_Any, 16, Top + 50, 210, 232)
	BindGadgetEvent(Picker, @Handler_Picker(), #PB_EventType_Change)

	HexField = UITK::String(#PB_Any, 246, Top + 56, Width - 262, 26, "", UITK::#Border | UITK::#HAlignCenter)
	BindGadgetEvent(HexField, @Handler_Hex(), #PB_EventType_Change)
	Gadget = UITK::Button(#PB_Any, 246, Top + 92, Width - 262, 28, "Revert this colour", UITK::#Border)
	BindGadgetEvent(Gadget, @Handler_Revert(), #PB_EventType_Change)
	Gadget = UITK::Button(#PB_Any, 246, Top + 126, 82, 28, "Copy", UITK::#Border)
	BindGadgetEvent(Gadget, @Handler_Copy(), #PB_EventType_Change)
	PasteButton = UITK::Button(#PB_Any, Width - 98, Top + 126, 82, 28, "Paste", UITK::#Border)
	BindGadgetEvent(PasteButton, @Handler_Paste(), #PB_EventType_Change)
	UITK::Disable(PasteButton, #True)
	LocateToggle = UITK::Toggle(#PB_Any, 246, Top + 166, Width - 262, 38, "Locate: paint it magenta")
	BindGadgetEvent(LocateToggle, @Handler_Locate(), #PB_EventType_Change)

	UITK::Label(#PB_Any, 16, Top + 296, 100, 30, "Corner radius", UITK::#HAlignLeft | UITK::#VAlignCenter)
	RadiusBar = UITK::TrackBar(#PB_Any, 124, Top + 292, Width - 140, 38, 0, 15, UITK::#TrackBar_ShowState)
	BindGadgetEvent(RadiusBar, @Handler_Radius(), #PB_EventType_Change)

	CloseGadgetList()

	BuiltInTheme(#True, @Working)
	AdoptTheme("")
	HideWindow(Editor, #False)
	BuildPreview()

	AddWindowTimer(Editor, 1, 20)
	BindEvent(#PB_Event_Timer, @Timer_Rebuild(), Editor)
EndProcedure
;}

OpenEditor()

Repeat
	If WaitWindowEvent() = #PB_Event_CloseWindow And EventWindow() = Editor
		If ConfirmDiscard()
			Break
		EndIf
	EndIf
ForEver
; IDE Options = PureBasic 6.50 (Windows - x64)
; CursorPosition = 289
; FirstLine = 267
; Folding = -------
; EnableXP
; DPIAware