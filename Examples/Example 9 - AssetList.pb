DeclareModule EnableAssetList :: EndDeclareModule
Module EnableAssetList :: EndModule

IncludeFile "../Library/UI-Toolkit.pbi"

Enumeration
	#Kind_Folder
	#Kind_Mesh
	#Kind_Texture
	#Kind_Sound
	#Kind_Script
	#__Kind_Count
EndEnumeration

#Kind_Mask = $FF
#Kind_Fixed = $100

Enumeration 1
	#Menu_Rename
	#Menu_NewFolder
	#Menu_Delete
EndEnumeration

Structure Row
	Text.s
	ImageID.i
	Info.i
	Level.l
	Folded.b
EndStructure

Global Window, List, DropZone, Preview, Status, Menu
Global Dim Icons(#__Kind_Count - 1)

Procedure KindIcon(Kind)
	Protected Image = CreateImage(#PB_Any, 20, 20, 32, #PB_Image_Transparent)
	
	StartVectorDrawing(ImageVectorOutput(Image))
	Select Kind
		Case #Kind_Mesh
			AddPathBox(3, 3, 14, 14)
			VectorSourceColor(RGBA($65, $AC, $FF, 255))
		Case #Kind_Texture
			AddPathCircle(10, 10, 8)
			VectorSourceColor(RGBA($39, $DA, $8A, 255))
		Case #Kind_Sound
			MovePathCursor(4, 3)
			AddPathLine(18, 10)
			AddPathLine(4, 17)
			ClosePath()
			VectorSourceColor(RGBA($FF, $0F, $84, 255))
		Default
			AddPathBox(4, 2, 12, 16)
			VectorSourceColor(RGBA($F0, $C0, $50, 255))
	EndSelect
	FillPath()
	StopVectorDrawing()
	
	ProcedureReturn ImageID(Image)
EndProcedure

; The AddGadgetItem flags carry the item's depth: what follows a folder at a greater depth is inside it.
Procedure AddItem(Position, Text.s, Level, Info)
	Protected Kind = Info & #Kind_Mask, Flags = Level, ImageID
	
	If Kind = #Kind_Folder
		Flags | UITK::#AssetList_Folder
	Else
		ImageID = Icons(Kind)
	EndIf
	
	If Info & #Kind_Fixed
		Flags | UITK::#AssetList_Fixed
	EndIf
	
	If Position >= CountGadgetItems(List)
		Position = -1
	EndIf
	If Position < 0
		Position = CountGadgetItems(List)
	EndIf
	
	AddGadgetItem(List, Position, Text, ImageID, Flags)
	SetGadgetItemData(List, Position, Info)
	
	ProcedureReturn Position
EndProcedure

Procedure SubtreeEnd(Item)
	Protected Level = GetGadgetItemAttribute(List, Item, UITK::#Attribute_AssetList_Level), Last = Item
	
	While Last + 1 < CountGadgetItems(List) And GetGadgetItemAttribute(List, Last + 1, UITK::#Attribute_AssetList_Level) > Level
		Last + 1
	Wend
	
	ProcedureReturn Last
EndProcedure

Procedure ShowSelection()
	Protected Item = GetGadgetState(List), Text.s
	
	If Item < 0
		Text = "Nothing selected"
	ElseIf GetGadgetItemAttribute(List, Item, UITK::#Attribute_AssetList_Folder)
		Text = GetGadgetItemText(List, Item) + " - folder holding " + Str(GetGadgetItemAttribute(List, Item, UITK::#Attribute_AssetList_Count)) + " item(s)"
	Else
		Text = GetGadgetItemText(List, Item)
	EndIf
	
	SetGadgetText(Status, Text)
EndProcedure

; A move inside the list is only reported - the list is left as it was, so that the host can refuse it, or move its own data along with it.
Procedure MoveItems(Source)
	Protected Target = GetGadgetAttribute(List, UITK::#Attribute_AssetList_MoveTarget)
	Protected Place = GetGadgetAttribute(List, UITK::#Attribute_AssetList_MovePlace)
	Protected Position, Level, Count, Shift, Item, i
	Protected NewList Rows.Row()
	
	If Target < 0
		Position = CountGadgetItems(List)
	Else
		Level = GetGadgetItemAttribute(List, Target, UITK::#Attribute_AssetList_Level)
		Select Place
			Case UITK::#AssetList_Before
				Position = Target
			Case UITK::#AssetList_Inside
				Position = SubtreeEnd(Target) + 1
				Level + 1
			Case UITK::#AssetList_After
				Position = SubtreeEnd(Target) + 1
		EndSelect
	EndIf
	
	Count = SubtreeEnd(Source) - Source + 1
	Shift = Level - GetGadgetItemAttribute(List, Source, UITK::#Attribute_AssetList_Level)
	
	For i = Source To Source + Count - 1
		AddElement(Rows())
		Rows()\Text = GetGadgetItemText(List, i)
		Rows()\Info = GetGadgetItemData(List, i)
		Rows()\Level = GetGadgetItemAttribute(List, i, UITK::#Attribute_AssetList_Level) + Shift
		Rows()\Folded = GetGadgetItemAttribute(List, i, UITK::#Attribute_AssetList_Folded)
	Next
	
	UITK::Freeze(List, #True)
	
	For i = 1 To Count
		RemoveGadgetItem(List, Source)
	Next
	
	If Position > Source
		Position - Count
	EndIf
	
	i = Position
	ForEach Rows()
		AddItem(i, Rows()\Text, Rows()\Level, Rows()\Info)
		i + 1
	Next
	
	i = Position
	ForEach Rows()
		If Rows()\Folded
			SetGadgetItemAttribute(List, i, UITK::#Attribute_AssetList_Folded, #True)
		EndIf
		i + 1
	Next
	
	SetGadgetState(List, Position)
	UITK::Freeze(List, #False)
	ShowSelection()
EndProcedure

Procedure NewFolder()
	Protected Item = GetGadgetState(List), Position = -1, Level
	
	If Item > -1
		Level = GetGadgetItemAttribute(List, Item, UITK::#Attribute_AssetList_Level)
		If GetGadgetItemAttribute(List, Item, UITK::#Attribute_AssetList_Folder)
			Level + 1
		EndIf
		Position = SubtreeEnd(Item) + 1
	EndIf
	
	Position = AddItem(Position, "New folder", Level, #Kind_Folder)
	SetGadgetState(List, Position)
	SetActiveGadget(List)
	SetGadgetAttribute(List, UITK::#Attribute_AssetList_EditItem, Position)
EndProcedure

Procedure DeleteItem()
	Protected Item = GetGadgetState(List), i
	
	If Item < 0 Or GetGadgetItemData(List, Item) & #Kind_Fixed
		ProcedureReturn
	EndIf
	
	For i = SubtreeEnd(Item) To Item Step -1
		RemoveGadgetItem(List, i)
	Next
	
	ShowSelection()
EndProcedure

Procedure Rename()
	If GetGadgetState(List) > -1
		SetActiveGadget(List)
		SetGadgetAttribute(List, UITK::#Attribute_AssetList_EditItem, GetGadgetState(List))
	EndIf
EndProcedure

Procedure OverPreview(X, Y)
	X + GadgetX(List)
	Y + GadgetY(List)
	ProcedureReturn Bool(X >= GadgetX(DropZone) And Y >= GadgetY(DropZone) And X < GadgetX(DropZone) + GadgetWidth(DropZone) And Y < GadgetY(DropZone) + GadgetHeight(DropZone))
EndProcedure

Procedure Handler_List()
	Select EventType()
		Case #PB_EventType_Change
			ShowSelection()
			
		Case UITK::#EventType_AssetListFold
			SetGadgetText(Status, GetGadgetItemText(List, EventData()) + " folded: " + Str(GetGadgetItemAttribute(List, EventData(), UITK::#Attribute_AssetList_Folded)))
			
		Case UITK::#EventType_ItemTextChange
			SetGadgetText(Status, "Renamed to " + GetGadgetItemText(List, EventData()))
			
		Case UITK::#EventType_AssetListOpen
			SetGadgetText(Preview, "Opened " + GetGadgetItemText(List, EventData()))
			
		Case UITK::#EventType_AssetListDrag
			SetGadgetText(Status, "Dragging " + GetGadgetItemText(List, EventData()) + " - Escape or right click calls it off")
			
		Case UITK::#EventType_AssetListMove
			MoveItems(EventData())
			
		Case UITK::#EventType_AssetListDrop	; let go outside the list
			If OverPreview(GetGadgetAttribute(List, UITK::#Attribute_AssetList_DropX), GetGadgetAttribute(List, UITK::#Attribute_AssetList_DropY))
				SetGadgetText(Preview, "Dropped " + GetGadgetItemText(List, EventData()))
				ShowSelection()
			Else
				SetGadgetText(Status, "Dropped on nothing")
			EndIf
			
		Case UITK::#EventType_AssetListCancel
			SetGadgetText(Status, "Drag cancelled")
			
		Case UITK::#EventType_ItemRightClick
			UITK::ShowFlatMenu(Menu)
	EndSelect
EndProcedure

Procedure Handler_FileDrop()
	Protected Item = UITK::AssetListItemAt(List, EventDropX(), EventDropY()), Position = -1, Level
	Protected Files.s = EventDropFiles(), File.s, Kind, i
	
	If Item > -1
		Level = GetGadgetItemAttribute(List, Item, UITK::#Attribute_AssetList_Level)
		If GetGadgetItemAttribute(List, Item, UITK::#Attribute_AssetList_Folder)
			Level + 1
		EndIf
		Position = SubtreeEnd(Item) + 1
	EndIf
	
	For i = 1 To CountString(Files, Chr(10)) + 1
		File = StringField(Files, i, Chr(10))
		
		Select LCase(GetExtensionPart(File))
			Case "obj", "fbx", "gltf", "glb"
				Kind = #Kind_Mesh
			Case "png", "jpg", "jpeg", "bmp", "tga"
				Kind = #Kind_Texture
			Case "wav", "ogg", "mp3", "flac"
				Kind = #Kind_Sound
			Default
				Kind = #Kind_Script
		EndSelect
		
		Position = AddItem(Position, GetFilePart(File), Level, Kind)
		SetGadgetState(List, Position)
		Position + 1
	Next
	
	ShowSelection()
EndProcedure

Procedure Handler_Menu()
	Select EventMenu()
		Case #Menu_Rename
			Rename()
		Case #Menu_NewFolder
			NewFolder()
		Case #Menu_Delete
			DeleteItem()
	EndSelect
EndProcedure

Window = UITK::Window(#PB_Any, 0, 0, 620, 480, "UI Toolkit : AssetList", UITK::#DarkMode | UITK::#Window_CloseButton | UITK::#Window_ScreenCentered | UITK::#HAlignCenter)

For i = #Kind_Mesh To #__Kind_Count - 1
	Icons(i) = KindIcon(i)
Next

; #Editable turns on renaming in place, with F2
List = UITK::AssetList(#PB_Any, 20, 20, 280, 410, UITK::#Border | UITK::#Editable)
EnableGadgetDrop(List, #PB_Drop_Files, #PB_Drag_Copy)

Button = UITK::Button(#PB_Any, 320, 20, 90, 30, "New folder", UITK::#Border)
BindGadgetEvent(Button, @NewFolder(), #PB_EventType_Change)

Button = UITK::Button(#PB_Any, 415, 20, 90, 30, "Rename", UITK::#Border)
BindGadgetEvent(Button, @Rename(), #PB_EventType_Change)

Button = UITK::Button(#PB_Any, 510, 20, 90, 30, "Delete", UITK::#Border)
BindGadgetEvent(Button, @DeleteItem(), #PB_EventType_Change)

UITK::Label(#PB_Any, 320, 66, 280, 20, "Drag items to move them, folders included.", UITK::#HAlignLeft)
UITK::Label(#PB_Any, 320, 86, 280, 20, "Drop files from the explorer onto the list.", UITK::#HAlignLeft)
UITK::Label(#PB_Any, 320, 106, 280, 20, "Arrows browse and fold, Enter opens, F2", UITK::#HAlignLeft)
UITK::Label(#PB_Any, 320, 126, 280, 20, "renames, right click for the menu.", UITK::#HAlignLeft)
UITK::Label(#PB_Any, 320, 146, 280, 20, "The Library folder can't be moved or renamed.", UITK::#HAlignLeft)

DropZone = UITK::Container(#PB_Any, 320, 190, 280, 240, UITK::#Border)
Preview = UITK::Label(#PB_Any, 10, 10, 260, 220, "Drag an item here, or double click it", UITK::#HAlignCenter | UITK::#VAlignCenter)
CloseGadgetList()
Status = UITK::Label(#PB_Any, 20, 442, 580, 20, "", UITK::#HAlignLeft)

Menu = UITK::FlatMenu(UITK::#DarkMode)
UITK::AddFlatMenuItem(Menu, #Menu_Rename, -1, "Rename")
UITK::AddFlatMenuItem(Menu, #Menu_NewFolder, -1, "New folder")
UITK::AddFlatMenuSeparator(Menu, -1)
UITK::AddFlatMenuItem(Menu, #Menu_Delete, -1, "Delete")

AddItem(-1, "Characters", 0, #Kind_Folder)
AddItem(-1, "hero.glb", 1, #Kind_Mesh)
AddItem(-1, "hero_diffuse.png", 1, #Kind_Texture)
AddItem(-1, "Voices", 1, #Kind_Folder)
AddItem(-1, "hello.ogg", 2, #Kind_Sound)
AddItem(-1, "goodbye.ogg", 2, #Kind_Sound)
AddItem(-1, "Environment", 0, #Kind_Folder)
AddItem(-1, "tree.obj", 1, #Kind_Mesh)
AddItem(-1, "rock.obj", 1, #Kind_Mesh)
AddItem(-1, "grass.png", 1, #Kind_Texture)
AddItem(-1, "wind.ogg", 1, #Kind_Sound)
AddItem(-1, "Library", 0, #Kind_Folder | #Kind_Fixed)
AddItem(-1, "movement.pbi", 1, #Kind_Script)
AddItem(-1, "readme.txt", 0, #Kind_Script)

SetGadgetItemAttribute(List, 3, UITK::#Attribute_AssetList_Folded, #True)	; Voices starts folded
SetGadgetState(List, 1)
ShowSelection()

BindGadgetEvent(List, @Handler_List())
BindEvent(#PB_Event_GadgetDrop, @Handler_FileDrop(), Window, List)
BindEvent(#PB_Event_Menu, @Handler_Menu(), Window)

Repeat
	If WaitWindowEvent() = #PB_Event_CloseWindow
		End
	EndIf
ForEver

; IDE Options = PureBasic 6.50 (Windows - x64)
; CursorPosition = 362
; FirstLine = 51
; Folding = DA9
; EnableXP
; DPIAware