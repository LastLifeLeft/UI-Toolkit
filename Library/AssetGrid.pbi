;- Constants
#AssetGrid_Margin = 8
#AssetGrid_Gap = 6
#AssetGrid_Tile_MinWidth = 76
#AssetGrid_Tile_Height = 96
#AssetGrid_Tile_Radius = 4
#AssetGrid_Icon_Size = 50
#AssetGrid_Icon_Top = 8
#AssetGrid_Text_Inset = 4
#AssetGrid_Text_Height = 30					; two lines of the tile font
#AssetGrid_Header_Height = 26
#AssetGrid_TrackBarThickness = 7
#AssetGrid_Drag_Distance = 6

Enumeration
	#AssetGrid_Action_None
	#AssetGrid_Action_Press
	#AssetGrid_Action_Drag
EndEnumeration

CompilerIf #PB_Compiler_OS = #PB_OS_MacOS		; 4/3 of the Windows sizes, as the core fonts
	Global AssetGrid_Font = FontID(LoadFont(#PB_Any, "Helvetica Neue", 11, #PB_Font_HighQuality))
	Global AssetGrid_HeaderFont = FontID(LoadFont(#PB_Any, "Helvetica Neue", 12, #PB_Font_HighQuality | #PB_Font_Bold))
CompilerElseIf #PB_Compiler_OS = #PB_OS_Linux
	Global AssetGrid_Font = FontID(LoadFont(#PB_Any, "Sans", 8, #PB_Font_HighQuality))
	Global AssetGrid_HeaderFont = FontID(LoadFont(#PB_Any, "Sans", 9, #PB_Font_HighQuality | #PB_Font_Bold))
CompilerElse
	Global AssetGrid_Font = FontID(LoadFont(#PB_Any, "Segoe UI", 8, #PB_Font_HighQuality))
	Global AssetGrid_HeaderFont = FontID(LoadFont(#PB_Any, "Segoe UI Semibold", 9, #PB_Font_HighQuality))
CompilerEndIf

;- Structures
Structure AssetGrid_Item
	Text.Text
	Group.s
	ImageID.i
	*Data
	X.l											; the tile, in content coordinates
	Y.l
	HeaderY.l									; where this item's group caption sits when it opens a group, -1 otherwise
EndStructure

Structure AssetGridData Extends GadgetData
	TileWidth.l
	InternalHeight.l
	
	Action.b
	DragItem.l
	DragOriginX.l
	DragOriginY.l
	DragX.l										; where the pointer is while a drag goes on, in gadget points: outside the gadget, usually
	DragY.l
	DropX.l										; …and where the last one was let go
	DropY.l
	
	HoverItem.l
	EditCursor.i
	DragImage.i									; the tile, as the picture that follows the pointer
	
	VisibleScrollBar.b
	*ScrollBar.ScrollBarData
	
	List Items.AssetGrid_Item()
EndStructure

Declare AssetGrid_EventHandler(*GadgetData.AssetGridData, *Event.Event)
Declare AssetGrid_Redraw(*GadgetData.AssetGridData)

;- Geometry
Procedure AssetGrid_Layout(*GadgetData.AssetGridData)
	Protected Room, Columns, Column, Y, Started, Group.s
	
	With *GadgetData
		Room = \Width - #AssetGrid_Margin * 2 - #AssetGrid_TrackBarThickness - 2
		Columns = Max(1, (Room + #AssetGrid_Gap) / (#AssetGrid_Tile_MinWidth + #AssetGrid_Gap))
		\TileWidth = Max((Room - (Columns - 1) * #AssetGrid_Gap) / Columns, 16)
		
		BeginMeasuring()
		Y = #AssetGrid_Margin
		ForEach \Items()
			If Not Started Or \Items()\Group <> Group
				If Started
					Y + #AssetGrid_Tile_Height + #AssetGrid_Gap
				EndIf
				Started = #True
				Group = \Items()\Group
				Column = 0
				\Items()\HeaderY = -1
				If Group <> ""
					\Items()\HeaderY = Y
					Y + #AssetGrid_Header_Height
				EndIf
			Else
				\Items()\HeaderY = -1
				If Column = Columns
					Column = 0
					Y + #AssetGrid_Tile_Height + #AssetGrid_Gap
				EndIf
			EndIf
			
			\Items()\X = #AssetGrid_Margin + Column * (\TileWidth + #AssetGrid_Gap)
			\Items()\Y = Y
			Column + 1
			
			If \Items()\Text\Width <> \TileWidth - #AssetGrid_Text_Inset * 2
				\Items()\Text\Width = \TileWidth - #AssetGrid_Text_Inset * 2
				PrepareVectorTextBlock(@\Items()\Text)
			EndIf
		Next
		EndMeasuring()
		
		If Started
			Y + #AssetGrid_Tile_Height
		EndIf
		\InternalHeight = Y + #AssetGrid_Margin
		
		\VisibleScrollBar = Bool(\InternalHeight > \Height)
		ScrollBar_SetAttribute_Meta(\ScrollBar, #ScrollBar_Maximum, Max(\InternalHeight, 1))
		ScrollBar_SetAttribute_Meta(\ScrollBar, #ScrollBar_PageLength, Max(\Height, 1))
		ScrollBar_SetState_Meta(\ScrollBar, \ScrollBar\State)
	EndWith
EndProcedure

Procedure AssetGrid_LayoutMeta(*GadgetData.AssetGridData)
	With *GadgetData
		ScrollBar_ResizeMeta(\ScrollBar, \Width - #AssetGrid_TrackBarThickness - 2, 2, #AssetGrid_TrackBarThickness, Max(\Height - 4, 1))
		AssetGrid_Layout(*GadgetData)
	EndWith
EndProcedure

Procedure AssetGrid_ItemAt(*GadgetData.AssetGridData, X, Y)
	With *GadgetData
		Y + \ScrollBar\State
		ForEach \Items()
			If X >= \Items()\X And X < \Items()\X + \TileWidth And Y >= \Items()\Y And Y < \Items()\Y + #AssetGrid_Tile_Height
				ProcedureReturn ListIndex(\Items())
			EndIf
		Next
	EndWith
	
	ProcedureReturn -1
EndProcedure

Procedure AssetGrid_Focus(*GadgetData.AssetGridData)
	With *GadgetData
		If \State >= 0 And SelectElement(\Items(), \State)
			If \Items()\Y < \ScrollBar\State
				ScrollBar_SetState_Meta(\ScrollBar, \Items()\Y - #AssetGrid_Margin)
			ElseIf \Items()\Y + #AssetGrid_Tile_Height > \ScrollBar\State + \Height
				ScrollBar_SetState_Meta(\ScrollBar, \Items()\Y + #AssetGrid_Tile_Height + #AssetGrid_Margin - \Height)
			EndIf
		EndIf
	EndWith
EndProcedure

;- Drawing
Procedure AssetGrid_DrawIcon(X.d, Y.d, Size.d)	; a cube, for a model that has no picture
	Protected Half.d = Size * 0.5, Quarter.d = Size * 0.25
	
	MovePathCursor(X + Half, Y)
	AddPathLine(X + Size, Y + Quarter)
	AddPathLine(X + Size, Y + Size - Quarter)
	AddPathLine(X + Half, Y + Size)
	AddPathLine(X, Y + Size - Quarter)
	AddPathLine(X, Y + Quarter)
	ClosePath()
	MovePathCursor(X, Y + Quarter)
	AddPathLine(X + Half, Y + Half)
	AddPathLine(X + Size, Y + Quarter)
	MovePathCursor(X + Half, Y + Half)
	AddPathLine(X + Half, Y + Size)
EndProcedure

Procedure AssetGrid_DrawTile(*GadgetData.AssetGridData, *Item.AssetGrid_Item, X.d, Y.d, State)
	With *GadgetData
		AddPathRoundedBox(X, Y, \TileWidth, #AssetGrid_Tile_Height, #AssetGrid_Tile_Radius)
		VectorSourceColor(\ThemeData\BackColor[State])
		FillPath()
		
		If *Item\ImageID
			MovePathCursor(X + (\TileWidth - #AssetGrid_Icon_Size) * 0.5, Y + #AssetGrid_Icon_Top)
			DrawVectorImage(*Item\ImageID, 255, #AssetGrid_Icon_Size, #AssetGrid_Icon_Size)
		Else
			AssetGrid_DrawIcon(X + (\TileWidth - #AssetGrid_Icon_Size) * 0.5 + 4, Y + #AssetGrid_Icon_Top + 2, #AssetGrid_Icon_Size - 8)
			VectorSourceColor(SetAlpha(\ThemeData\TextColor[State], 140))
			StrokePath(1.5, #PB_Path_RoundCorner)
		EndIf
		
		VectorSourceColor(\ThemeData\TextColor[State])
		DrawVectorTextBlock(@*Item\Text, X + #AssetGrid_Text_Inset, Y + #AssetGrid_Icon_Top + #AssetGrid_Icon_Size + 5)
	EndWith
EndProcedure

Procedure AssetGrid_Redraw(*GadgetData.AssetGridData)
	Protected Top, Index, State, X.d, Y.d, HeaderY.d
	
	With *GadgetData
		If \Border
			AddPathRoundedBox(\OriginX + 1, \OriginY + 1, \Width - 2, \Height - 2, \ThemeData\CornerRadius, \CornerType)
			VectorSourceColor(\ThemeData\LineColor[#Cold])
			StrokePath(2, #PB_Path_Preserve)
		Else
			AddPathRoundedBox(\OriginX, \OriginY, \Width, \Height, \ThemeData\CornerRadius, \CornerType)
		EndIf
		VectorSourceColor(\ThemeData\ShadeColor[#Cold])
		FillPath(#PB_Path_Preserve)
		ClipPath()
		
		Top = \ScrollBar\State
		
		ForEach \Items()
			Index = ListIndex(\Items())
			
			If \Items()\HeaderY >= 0
				HeaderY = \OriginY + \Items()\HeaderY - Top
				If HeaderY < \OriginY + \Height And HeaderY + #AssetGrid_Header_Height > \OriginY
					VectorFont(AssetGrid_HeaderFont)
					VectorSourceColor(SetAlpha(\ThemeData\TextColor[#Cold], 160))
					MovePathCursor(\OriginX + #AssetGrid_Margin, HeaderY + (#AssetGrid_Header_Height - VectorTextHeight("Ag")) * 0.5)
					DrawVectorText(TextBlock_Ellipsise(\Items()\Group, \Width - #AssetGrid_Margin * 2 - #AssetGrid_TrackBarThickness))
				EndIf
			EndIf
			
			X = \OriginX + \Items()\X
			Y = \OriginY + \Items()\Y - Top
			If Y + #AssetGrid_Tile_Height <= \OriginY Or Y >= \OriginY + \Height
				Continue
			EndIf
			
			If Index = \State
				State = #Hot
			ElseIf Index = \HoverItem
				State = #Warm
			Else
				State = #Cold
			EndIf
			
			AssetGrid_DrawTile(*GadgetData, @\Items(), X, Y, State)
			
			If \Action = #AssetGrid_Action_Drag And Index = \DragItem
				AddPathRoundedBox(X + 1, Y + 1, \TileWidth - 2, #AssetGrid_Tile_Height - 2, #AssetGrid_Tile_Radius)
				VectorSourceColor(\ThemeData\LineColor[#Hot])
				StrokePath(2)
			EndIf
		Next
		
		If \VisibleScrollBar
			\ScrollBar\Redraw(\ScrollBar)
		EndIf
	EndWith
EndProcedure

;- Dragging
Procedure AssetGrid_Capture(*GadgetData.AssetGridData, State)	; held across other windows, the preview's included, until the button comes up
	CompilerIf #PB_Compiler_OS = #PB_OS_Windows
		If State
			SetCapture_(GadgetID(*GadgetData\Gadget))
		ElseIf GetCapture_() = GadgetID(*GadgetData\Gadget)
			ReleaseCapture_()
		EndIf
	CompilerEndIf
EndProcedure

Procedure AssetGrid_ShowDragImage(*GadgetData.AssetGridData)	; the tile lifted off the strip, following the pointer
	CompilerIf #PB_Compiler_OS = #PB_OS_Windows
		Protected Scale.d = CanvasScale(*GadgetData\Gadget)
		
		With *GadgetData
			If SelectElement(\Items(), \DragItem) = 0
				ProcedureReturn
			EndIf
			
			\DragImage = CreateImage(#PB_Any, Round(\TileWidth * Scale, #PB_Round_Up), Round(#AssetGrid_Tile_Height * Scale, #PB_Round_Up), 32)
			If \DragImage = 0
				ProcedureReturn
			EndIf
			
			If StartVectorDrawing(ImageVectorOutput(\DragImage))
				ScaleCoordinates(Scale, Scale)
				AddPathBox(0, 0, \TileWidth, #AssetGrid_Tile_Height)
				VectorSourceColor(\ThemeData\ShadeColor[#Cold])
				FillPath()
				MeasuringDepth + 1
				AssetGrid_DrawTile(*GadgetData, @\Items(), 0, 0, #Hot)
				MeasuringDepth - 1
				StopVectorDrawing()
			EndIf
			
			ADND_OffsetX = \Items()\X - \DragOriginX
			ADND_OffsetY = \Items()\Y - \ScrollBar\State - \DragOriginY
			ADND_ShowPreview(ImageID(\DragImage))
		EndWith
	CompilerEndIf
EndProcedure

Procedure AssetGrid_HideDragImage(*GadgetData.AssetGridData)
	CompilerIf #PB_Compiler_OS = #PB_OS_Windows
		If *GadgetData\DragImage
			ADND_HidePreview()
			FreeImage(*GadgetData\DragImage)
			*GadgetData\DragImage = 0
		EndIf
	CompilerEndIf
EndProcedure

Procedure AssetGrid_Cancel(*GadgetData.AssetGridData)
	With *GadgetData
		If \Action = #AssetGrid_Action_Drag
			PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_AssetGridCancel, \DragItem)
		EndIf
		If \Action > #AssetGrid_Action_None
			\Action = #AssetGrid_Action_None
			AssetGrid_Capture(*GadgetData, #False)
			AssetGrid_HideDragImage(*GadgetData)
		EndIf
	EndWith
EndProcedure

Procedure AssetGrid_EventHandler(*GadgetData.AssetGridData, *Event.Event)
	Protected Redraw, HoverItem = -1, ScrollBar, Item, Cursor = *GadgetData\EditCursor
	
	With *GadgetData
		Select *Event\EventType
			Case #MouseLeave ;{
				If \HoverItem > -1 And \Action = #AssetGrid_Action_None
					\HoverItem = -1
					Redraw = #True
				EndIf
				
				If \ScrollBar\MouseState
					\ScrollBar\MouseState = #Cold
					Redraw = #True
				EndIf
				;}
			Case #MouseMove ;{
				Cursor = #PB_Cursor_Default
				
				If \Action = #AssetGrid_Action_Press
					If Abs(*Event\MouseX - \DragOriginX) > #AssetGrid_Drag_Distance Or Abs(*Event\MouseY - \DragOriginY) > #AssetGrid_Drag_Distance
						\Action = #AssetGrid_Action_Drag
						PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_AssetGridDrag, \DragItem)
						AssetGrid_ShowDragImage(*GadgetData)
						Redraw = #True
					EndIf
				EndIf
				
				If \Action = #AssetGrid_Action_Drag
					\DragX = *Event\MouseX
					\DragY = *Event\MouseY
					PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_AssetGridDragMove, \DragItem)
					Cursor = #PB_Cursor_Hand
				ElseIf \Action = #AssetGrid_Action_None
					If \VisibleScrollBar And (*Event\MouseX >= \ScrollBar\OriginX Or \ScrollBar\Drag)
						Redraw | ScrollBar_EventHandler(\ScrollBar, *Event)
						ScrollBar = #True
					Else
						HoverItem = AssetGrid_ItemAt(*GadgetData, *Event\MouseX, *Event\MouseY)
					EndIf
					
					If \ScrollBar\MouseState And ScrollBar = #False And \ScrollBar\Drag = #False
						\ScrollBar\MouseState = #Cold
						Redraw = #True
					EndIf
					
					If \HoverItem <> HoverItem
						\HoverItem = HoverItem
						Redraw = #True
					EndIf
				EndIf
				;}
			Case #LeftButtonDown ;{
				If \ScrollBar\MouseState
					Redraw | ScrollBar_EventHandler(\ScrollBar, *Event)
				Else
					Item = AssetGrid_ItemAt(*GadgetData, *Event\MouseX, *Event\MouseY)
					If Item <> \State
						\State = Item
						Redraw = #True
						PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
					EndIf
					
					If Item > -1
						\Action = #AssetGrid_Action_Press
						\DragItem = Item
						\DragOriginX = *Event\MouseX
						\DragOriginY = *Event\MouseY
						AssetGrid_Capture(*GadgetData, #True)
					EndIf
				EndIf
				;}
			Case #LeftButtonUp ;{
				If \Action = #AssetGrid_Action_Drag
					\DropX = *Event\MouseX
					\DropY = *Event\MouseY
					PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_AssetGridDrop, \DragItem)
					Redraw = #True
				EndIf
				
				If \Action > #AssetGrid_Action_None
					\Action = #AssetGrid_Action_None
					AssetGrid_Capture(*GadgetData, #False)
					AssetGrid_HideDragImage(*GadgetData)
				EndIf
				
				If \ScrollBar\Drag
					Redraw | ScrollBar_EventHandler(\ScrollBar, *Event)
				EndIf
				;}
			Case #LeftDoubleClick ;{
				Item = AssetGrid_ItemAt(*GadgetData, *Event\MouseX, *Event\MouseY)
				If Item > -1
					PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_AssetGridOpen, Item)
				EndIf
				;}
			Case #RightButtonDown, #LostFocus ;{
				If \Action = #AssetGrid_Action_Drag
					Redraw = #True
				EndIf
				AssetGrid_Cancel(*GadgetData)
				;}
			Case #KeyDown ;{
				If *Event\Param = #PB_Shortcut_Escape And \Action > #AssetGrid_Action_None
					If \Action = #AssetGrid_Action_Drag
						Redraw = #True
					EndIf
					AssetGrid_Cancel(*GadgetData)
				EndIf
				;}
			Case #MouseWheel ;{
				If \VisibleScrollBar And \Action = #AssetGrid_Action_None
					ScrollBar_SetState_Meta(\ScrollBar, \ScrollBar\State - *Event\Param * (#AssetGrid_Tile_Height + #AssetGrid_Gap) / 2)
					\HoverItem = AssetGrid_ItemAt(*GadgetData, *Event\MouseX, *Event\MouseY)
					Redraw = #True
				EndIf
				;}
		EndSelect
		
		If Cursor <> \EditCursor
			\EditCursor = Cursor
			\OriginalVT\SetGadgetAttribute(\this, #PB_Canvas_Cursor, \EditCursor)
		EndIf
		
		If Redraw
			RedrawObject()
		EndIf
	EndWith
	
	ProcedureReturn Redraw
EndProcedure

;- Items
Procedure AssetGrid_AddItem(*This.PB_Gadget, Position.l, *Text, ImageID, Flags.l)
	Protected *GadgetData.AssetGridData = *this\vt, *NewItem.AssetGrid_Item, Result
	
	With *GadgetData
		If Position > -1 And Position < ListSize(\Items())
			SelectElement(\Items(), Position)
			*NewItem = InsertElement(\Items())
		Else
			LastElement(\Items())
			*NewItem = AddElement(\Items())
		EndIf
		
		Result = ListIndex(\Items())
		\State = IndexAfterInsert(\State, Result)
		\HoverItem = -1
		
		*NewItem\ImageID = ImageID
		*NewItem\Text\OriginalText = PeekGadgetText(*Text)
		*NewItem\Text\FontID = AssetGrid_Font
		*NewItem\Text\LineLimit = 2
		*NewItem\Text\Height = #AssetGrid_Text_Height
		*NewItem\Text\HAlign = #HAlignCenter
		*NewItem\Text\VAlign = #VAlignTop
		*NewItem\Text\Width = -1							; measured by the layout, once the tile width is known
		
		AssetGrid_Layout(*GadgetData)
		RedrawObject()
	EndWith
	
	ProcedureReturn Result
EndProcedure

Procedure AssetGrid_RemoveItem(*This.PB_Gadget, Position.l)
	Protected *GadgetData.AssetGridData = *this\vt
	
	With *GadgetData
		If Position < 0 Or Not SelectElement(\Items(), Position)
			ProcedureReturn #False
		EndIf
		
		AssetGrid_Cancel(*GadgetData)
		DeleteElement(\Items())
		\State = IndexAfterRemove(\State, Position)
		\HoverItem = -1
		
		AssetGrid_Layout(*GadgetData)
		RedrawObject()
	EndWith
	
	ProcedureReturn #True
EndProcedure

Procedure AssetGrid_CountItem(*this.PB_Gadget)
	Protected *GadgetData.AssetGridData = *this\vt
	ProcedureReturn ListSize(*GadgetData\Items())
EndProcedure

Procedure AssetGrid_ClearItems(*this.PB_Gadget)
	Protected *GadgetData.AssetGridData = *this\vt
	
	With *GadgetData
		AssetGrid_Cancel(*GadgetData)
		ClearList(\Items())
		\State = -1
		\HoverItem = -1
		
		ScrollBar_SetState_Meta(\ScrollBar, 0)
		AssetGrid_Layout(*GadgetData)
		RedrawObject()
	EndWith
EndProcedure

Procedure.s AssetGrid_GetItemText(*this.PB_Gadget, Position.l, Column.l)
	Protected *GadgetData.AssetGridData = *this\vt
	
	With *GadgetData
		If Position >= 0 And SelectElement(\Items(), Position)
			If Column = 1
				ProcedureReturn \Items()\Group
			EndIf
			ProcedureReturn \Items()\Text\OriginalText
		EndIf
	EndWith
	
	ProcedureReturn ""
EndProcedure

Procedure AssetGrid_SetItemText(*this.PB_Gadget, Position.l, *Text, Column.l)	; column 1 is the item's group: consecutive items of one group sit under its caption
	Protected *GadgetData.AssetGridData = *this\vt
	
	With *GadgetData
		If Position >= 0 And SelectElement(\Items(), Position)
			If Column = 1
				\Items()\Group = PeekGadgetText(*Text)
			Else
				\Items()\Text\OriginalText = PeekGadgetText(*Text)
				\Items()\Text\Width = -1
			EndIf
			
			AssetGrid_Layout(*GadgetData)
			RedrawObject()
		EndIf
	EndWith
EndProcedure

Procedure AssetGrid_GetItemData(*this.PB_Gadget, Position.l)
	Protected *GadgetData.AssetGridData = *this\vt
	
	If Position >= 0 And SelectElement(*GadgetData\Items(), Position)
		ProcedureReturn *GadgetData\Items()\Data
	EndIf
	
	ProcedureReturn 0
EndProcedure

Procedure AssetGrid_SetItemData(*this.PB_Gadget, Position.l, *Data)
	Protected *GadgetData.AssetGridData = *this\vt
	
	If Position >= 0 And SelectElement(*GadgetData\Items(), Position)
		*GadgetData\Items()\Data = *Data
	EndIf
EndProcedure

Procedure AssetGrid_SetItemImage(*this.PB_Gadget, Position.l, ImageID)
	Protected *GadgetData.AssetGridData = *this\vt
	
	With *GadgetData
		If Position >= 0 And SelectElement(\Items(), Position)
			\Items()\ImageID = ImageID
			RedrawObject()
		EndIf
	EndWith
EndProcedure

Procedure AssetGrid_GetItemImage(*this.PB_Gadget, Position.l)
	Protected *GadgetData.AssetGridData = *this\vt
	
	If Position >= 0 And SelectElement(*GadgetData\Items(), Position)
		ProcedureReturn *GadgetData\Items()\ImageID
	EndIf
	
	ProcedureReturn 0
EndProcedure

Procedure AssetGrid_SetState(*this.PB_Gadget, State)
	Protected *GadgetData.AssetGridData = *this\vt
	
	With *GadgetData
		\State = Clamp(State, -1, ListSize(\Items()) - 1)
		AssetGrid_Focus(*GadgetData)
		RedrawObject()
	EndWith
EndProcedure

Procedure AssetGrid_GetAttribute(*This.PB_Gadget, Attribute)
	Protected *GadgetData.AssetGridData = *this\vt
	
	With *GadgetData
		Select Attribute
			Case #Attribute_AssetGrid_DragX
				ProcedureReturn \DragX
			Case #Attribute_AssetGrid_DragY
				ProcedureReturn \DragY
			Case #Attribute_AssetGrid_DropX
				ProcedureReturn \DropX
			Case #Attribute_AssetGrid_DropY
				ProcedureReturn \DropY
			Case #Attribute_AssetGrid_HoverItem
				ProcedureReturn \HoverItem
		EndSelect
	EndWith
	
	ProcedureReturn Default_GetAttribute(*This, Attribute)
EndProcedure

;- Gadget
Procedure AssetGrid_Resize(*This.PB_Gadget, x.l, y.l, Width.l, Height.l)
	Protected *GadgetData.AssetGridData = *this\vt
	
	*this\VT = *GadgetData\OriginalVT
	ResizeGadget(*GadgetData\Gadget, x, y, Width, Height)
	*this\VT = *GadgetData
	
	With *GadgetData
		\Width = GadgetWidth(\Gadget)
		\Height = GadgetHeight(\Gadget)
		AssetGrid_LayoutMeta(*GadgetData)
		RedrawObject()
	EndWith
EndProcedure

Procedure AssetGrid_Free(*this.PB_Gadget)
	Protected *GadgetData.AssetGridData = *this\vt
	
	AssetGrid_Capture(*GadgetData, #False)
	AssetGrid_HideDragImage(*GadgetData)
	FreeStructureX(*GadgetData\ScrollBar)
	
	ProcedureReturn Default_FreeGadget(*this)
EndProcedure

Procedure AssetGrid_Meta(*GadgetData.AssetGridData, *ThemeData, Gadget, x, y, Width, Height, Flags)
	*GadgetData\ThemeData = *ThemeData
	InitializeObject(AssetGrid)
	
	With *GadgetData
		\VT\GetGadgetState = @Default_GetState()
		\VT\SetGadgetState = @AssetGrid_SetState()
		\VT\AddGadgetItem3 = @AssetGrid_AddItem()
		\VT\RemoveGadgetItem = @AssetGrid_RemoveItem()
		\VT\CountGadgetItems = @AssetGrid_CountItem()
		\VT\ClearGadgetItemList = @AssetGrid_ClearItems()
		\VT\GetGadgetItemText = @AssetGrid_GetItemText()
		\VT\SetGadgetItemText = @AssetGrid_SetItemText()
		\VT\GetGadgetItemData = @AssetGrid_GetItemData()
		\VT\SetGadgetItemData = @AssetGrid_SetItemData()
		\VT\SetGadgetItemImage = @AssetGrid_SetItemImage()
		\VT\GetGadgetItemImage = @AssetGrid_GetItemImage()
		\VT\GetGadgetAttribute = @AssetGrid_GetAttribute()
		\VT\ResizeGadget = @AssetGrid_Resize()
		\VT\FreeGadget = @AssetGrid_Free()
		
		; Enable only the needed events
		\SupportedEvent[#MouseLeave] = #True
		\SupportedEvent[#MouseMove] = #True
		\SupportedEvent[#LeftButtonDown] = #True
		\SupportedEvent[#LeftButtonUp] = #True
		\SupportedEvent[#LeftDoubleClick] = #True
		\SupportedEvent[#RightButtonDown] = #True
		\SupportedEvent[#MouseWheel] = #True
		\SupportedEvent[#KeyDown] = #True
		\SupportedEvent[#LostFocus] = #True
		
		\State = -1
		\HoverItem = -1
		
		AllocateStructureX(\ScrollBar, ScrollBarData)
		ScrollBar_Meta(\ScrollBar, *ThemeData, -1, 0, 0, #AssetGrid_TrackBarThickness, #AssetGrid_TrackBarThickness, 0, 1, 1, #Gadget_Vertical | #Gadget_Meta)
		
		AssetGrid_LayoutMeta(*GadgetData)
	EndWith
EndProcedure

Procedure AssetGrid(Gadget, x, y, Width, Height, Flags = #Default)
	Protected Result, *this.PB_Gadget, *GadgetData.AssetGridData, *ThemeData
	
	Result = CanvasGadget(Gadget, x, y, Width, Height, #PB_Canvas_Keyboard)
	
	If Result
		CreateGadgetObject(AssetGridData)
		AssetGrid_Meta(*GadgetData, *ThemeData, Gadget, x, y, Width, Height, Flags)
		
		RedrawObject()
	EndIf
	
	ProcedureReturn Result
EndProcedure

; IDE Options = PureBasic 6.50 (Windows - x64)
; CursorPosition = 295
; FirstLine = 73
; Folding = AAnAAAy
; EnableXP
; DPIAware