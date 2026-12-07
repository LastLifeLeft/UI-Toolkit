DeclareModule EnableAssetGrid :: EndDeclareModule
Module EnableAssetGrid :: EndModule

IncludeFile "../Library/UI-Toolkit.pbi"

#Asset_Size = 48

Structure Asset
	Name.s
	Group.s
	Shape.b
	Color.l
	Image.i
EndStructure

Structure Placed
	*Asset.Asset
	X.l
	Y.l
EndStructure

Global Window, Grid, Search, Stage, Status
Global NewList Assets.Asset()
Global NewList Placed.Placed()
Global *Ghost.Asset, GhostX, GhostY
Global VisibleDrag

Procedure AssetImage(Shape, Color)
	Protected Image = CreateImage(#PB_Any, #Asset_Size, #Asset_Size, 32, #PB_Image_Transparent)
	Protected r = Red(Color), g = Green(Color), b = Blue(Color)

	StartVectorDrawing(ImageVectorOutput(Image))
	Select Shape
		Case 0
			AddPathBox(6, 6, 36, 36)
		Case 1
			AddPathCircle(24, 24, 20)
		Case 2
			MovePathCursor(24, 4)
			AddPathLine(44, 42)
			AddPathLine(4, 42)
			ClosePath()
		Case 3
			MovePathCursor(24, 2)
			AddPathLine(46, 24)
			AddPathLine(24, 46)
			AddPathLine(2, 24)
			ClosePath()
	EndSelect
	VectorSourceColor(RGBA(r, g, b, 255))
	FillPath()
	StopVectorDrawing()

	ProcedureReturn Image
EndProcedure

Procedure AddAsset(Name.s, Group.s, Shape, Color)
	AddElement(Assets())
	Assets()\Name = Name
	Assets()\Group = Group
	Assets()\Shape = Shape
	Assets()\Color = Color
	If Shape > -1
		Assets()\Image = AssetImage(Shape, Color)
	EndIf
EndProcedure

Procedure FillGrid()
	Protected Filter.s = LCase(GetGadgetText(Search)), Item, ImageID, Group

	UITK::Freeze(Grid, #True)
	ClearGadgetItems(Grid)

	For Group = 0 To 2
		ForEach Assets()
			If Assets()\Group <> StringField("Props,Nature,Models", Group + 1, ",") Or (Filter <> "" And Not FindString(LCase(Assets()\Name), Filter))
				Continue
			EndIf

			If Assets()\Image
				ImageID = ImageID(Assets()\Image)
			Else
				ImageID = 0
			EndIf

			Item = CountGadgetItems(Grid)
			AddGadgetItem(Grid, -1, Assets()\Name, ImageID)
			SetGadgetItemText(Grid, Item, Assets()\Group, 1)	; column 1 is the group
			SetGadgetItemData(Grid, Item, @Assets())
		Next
	Next

	UITK::Freeze(Grid, #False)
	SetGadgetText(Status, Str(CountGadgetItems(Grid)) + " asset(s)")
EndProcedure

Procedure DrawPlaced(*Asset.Asset, X, Y, Alpha)
	If *Asset\Image
		MovePathCursor(X - #Asset_Size / 2, Y - #Asset_Size / 2)
		DrawVectorImage(ImageID(*Asset\Image), Alpha)
	Else
		AddPathBox(X - #Asset_Size / 2, Y - #Asset_Size / 2, #Asset_Size, #Asset_Size)
		VectorSourceColor(RGBA(180, 180, 190, Alpha))
		StrokePath(2)
	EndIf
EndProcedure

Procedure RedrawStage()
	Protected Scale.d = DesktopResolutionX()

	If StartVectorDrawing(CanvasVectorOutput(Stage))
		ScaleCoordinates(Scale, Scale)
		AddPathBox(0, 0, GadgetWidth(Stage), GadgetHeight(Stage))
		VectorSourceColor(RGBA(38, 40, 47, 255))
		FillPath()

		ForEach Placed()
			DrawPlaced(Placed()\Asset, Placed()\X, Placed()\Y, 255)
		Next

		If *Ghost
			DrawPlaced(*Ghost, GhostX, GhostY, 110)
		EndIf

		StopVectorDrawing()
	EndIf
EndProcedure

Procedure Place(*Asset.Asset, X, Y)
	AddElement(Placed())
	Placed()\Asset = *Asset
	Placed()\X = X
	Placed()\Y = Y
	SetGadgetText(Status, *Asset\Name + " placed at " + Str(X) + ", " + Str(Y))
EndProcedure

Procedure OverStage(X, Y)
	GhostX = X + GadgetX(Grid) - GadgetX(Stage)
	GhostY = Y + GadgetY(Grid) - GadgetY(Stage)
	ProcedureReturn Bool(GhostX >= 0 And GhostY >= 0 And GhostX < GadgetWidth(Stage) And GhostY < GadgetHeight(Stage))
EndProcedure

Procedure Handler_Grid()
	Protected *Asset.Asset

	Select EventType()
		Case #PB_EventType_Change
			If GetGadgetState(Grid) > -1
				SetGadgetText(Status, GetGadgetItemText(Grid, GetGadgetState(Grid)) + " (" + GetGadgetItemText(Grid, GetGadgetState(Grid), 1) + ")")
			EndIf

		Case UITK::#EventType_AssetGridDrag
			VisibleDrag = #True
			SetGadgetText(Status, "Dragging " + GetGadgetItemText(Grid, EventData()) + " - Escape or right click calls it off")

		Case UITK::#EventType_AssetGridDragMove
			*Ghost = 0
			If OverStage(GetGadgetAttribute(Grid, UITK::#Attribute_AssetGrid_DragX), GetGadgetAttribute(Grid, UITK::#Attribute_AssetGrid_DragY))
				*Ghost = GetGadgetItemData(Grid, EventData())
				If VisibleDrag
					VisibleDrag = #False
					UITK::DragPreviewVisible(#False)	; the stage's ghost takes over
				EndIf
			ElseIf Not VisibleDrag
				VisibleDrag = #True
				UITK::DragPreviewVisible(#True)
			EndIf
			RedrawStage()

		Case UITK::#EventType_AssetGridDrop
			*Ghost = 0
			If OverStage(GetGadgetAttribute(Grid, UITK::#Attribute_AssetGrid_DropX), GetGadgetAttribute(Grid, UITK::#Attribute_AssetGrid_DropY))
				Place(GetGadgetItemData(Grid, EventData()), GhostX, GhostY)
			Else
				SetGadgetText(Status, "Dropped outside the stage")
			EndIf
			RedrawStage()

		Case UITK::#EventType_AssetGridCancel
			*Ghost = 0
			RedrawStage()
			SetGadgetText(Status, "Drag cancelled")

		Case UITK::#EventType_AssetGridOpen	; double click: straight to the middle of the stage
			*Asset = GetGadgetItemData(Grid, EventData())
			Place(*Asset, GadgetWidth(Stage) / 2, GadgetHeight(Stage) / 2)
			RedrawStage()
	EndSelect
EndProcedure

Procedure Handler_Search()
	FillGrid()
EndProcedure

Procedure Handler_Clear()
	ClearList(Placed())
	RedrawStage()
EndProcedure

Window = UITK::Window(#PB_Any, 0, 0, 820, 480, "UI Toolkit : AssetGrid", UITK::#DarkMode | UITK::#Window_CloseButton | UITK::#Window_ScreenCentered | UITK::#HAlignCenter)

UITK::Label(#PB_Any, 20, 20, 60, 24, "Search", UITK::#HAlignLeft | UITK::#VAlignCenter)
Search = UITK::String(#PB_Any, 80, 20, 220, 24, "", UITK::#Border)

Grid = UITK::AssetGrid(#PB_Any, 20, 54, 280, 366, UITK::#Border)

Stage = CanvasGadget(#PB_Any, 316, 20, 484, 400)

Button = UITK::Button(#PB_Any, 700, 434, 100, 30, "Clear stage", UITK::#Border)
BindGadgetEvent(Button, @Handler_Clear(), #PB_EventType_Change)

UITK::Label(#PB_Any, 20, 430, 660, 20, "Drag a tile onto the stage, or double click it. The wheel scrolls the grid.", UITK::#HAlignLeft)
Status = UITK::Label(#PB_Any, 20, 450, 660, 20, "", UITK::#HAlignLeft)

AddAsset("Crate", "Props", 0, RGB($F0, $A0, $50))
AddAsset("Barrel", "Props", 1, RGB($C0, $78, $48))
AddAsset("Road cone", "Props", 2, RGB($FF, $70, $30))
AddAsset("Gem", "Props", 3, RGB($65, $AC, $FF))
AddAsset("Street lamp with a very long name", "Props", 1, RGB($F0, $E0, $80))
AddAsset("Pine", "Nature", 2, RGB($39, $DA, $8A))
AddAsset("Bush", "Nature", 1, RGB($50, $A8, $60))
AddAsset("Rock", "Nature", 3, RGB($98, $9C, $A8))
AddAsset("Pond", "Nature", 1, RGB($40, $90, $D0))
AddAsset("Teapot", "Models", -1, 0)
AddAsset("Spaceship", "Models", -1, 0)

FillGrid()
RedrawStage()

BindGadgetEvent(Grid, @Handler_Grid())
BindGadgetEvent(Search, @Handler_Search(), #PB_EventType_Change)

Repeat
	If WaitWindowEvent() = #PB_Event_CloseWindow
		End
	EndIf
ForEver

; IDE Options = PureBasic 6.50 (Windows - x64)
; Folding = DA-
; EnableXP
; DPIAware