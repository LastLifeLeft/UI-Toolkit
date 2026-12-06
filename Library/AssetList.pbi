;- Constants
#AssetList_Margin = 4
#AssetList_Row_Height = 24
#AssetList_Fold_Width = 16
#AssetList_Indent = 14
#AssetList_Icon_Size = 20
#AssetList_Icon_Gap = 6
#AssetList_Row_Radius = 3
#AssetList_Count_Width = 36
#AssetList_TrackBarThickness = 7
#AssetList_Drag_Distance = 6
#AssetList_Scroll_Zone = 16
#AssetList_Max_Level = 63

Enumeration
	#AssetList_Action_None
	#AssetList_Action_Press
	#AssetList_Action_Drag
EndEnumeration

CompilerIf #PB_Compiler_OS = #PB_OS_MacOS
	Global AssetList_FolderFont = FontID(LoadFont(#PB_Any, "Helvetica Neue", 12, #PB_Font_HighQuality | #PB_Font_Bold))
CompilerElseIf #PB_Compiler_OS = #PB_OS_Linux
	Global AssetList_FolderFont = FontID(LoadFont(#PB_Any, "Sans", 9, #PB_Font_HighQuality | #PB_Font_Bold))
CompilerElse
	Global AssetList_FolderFont = FontID(LoadFont(#PB_Any, "Segoe UI Semibold", 9, #PB_Font_HighQuality))
CompilerEndIf

;- Structures
Structure AssetList_Item
	Text.Text
	Folder.b
	Fixed.b
	Folded.b
	Level.l
	ImageID.i
	*Data
	Count.l
	Y.l											; -1 while a folder above it is folded
EndStructure

Structure AssetListData Extends GadgetData
	InternalHeight.l
	TextX.l
	
	Action.b
	DragItem.l
	DragOriginX.l
	DragOriginY.l
	DragX.l
	DragY.l
	DropX.l
	DropY.l
	MoveTarget.l
	MovePlace.l
	
	HoverItem.l
	EditCursor.i
	DragImage.i
	
	Editable.b
	EditItem.l
	InEditor.b
	*String.StringData
	
	VisibleScrollBar.b
	*ScrollBar.ScrollBarData
	
	List Items.AssetList_Item()
EndStructure

Declare AssetList_EventHandler(*GadgetData.AssetListData, *Event.Event)
Declare AssetList_Redraw(*GadgetData.AssetListData)

;- Geometry
Procedure AssetList_RowWidth(*GadgetData.AssetListData)
	ProcedureReturn Max(*GadgetData\Width - #AssetList_Margin * 2 - Bool(*GadgetData\VisibleScrollBar) * (#AssetList_TrackBarThickness + 2), 1)
EndProcedure

Procedure AssetList_Layout(*GadgetData.AssetListData)
	Protected Y, FoldedLevel, HasImage, TextWidth, Pass, Depth, Loop
	Protected Dim *Open.AssetList_Item(#AssetList_Max_Level + 1)
	
	With *GadgetData
		ForEach \Items()
			If \Items()\ImageID And Not \Items()\Folder
				HasImage = #True
				Break
			EndIf
		Next
		\TextX = #AssetList_Margin + #AssetList_Fold_Width + Bool(HasImage) * (#AssetList_Icon_Size + #AssetList_Icon_Gap)
		
		For Pass = 0 To 1
			Y = #AssetList_Margin
			FoldedLevel = -1
			Depth = 0
			ForEach \Items()
				While Depth > 0 And *Open(Depth - 1)\Level >= \Items()\Level
					Depth - 1
				Wend
				If \Items()\Folder
					\Items()\Count = 0
				Else
					For Loop = 0 To Depth - 1
						*Open(Loop)\Count + 1
					Next
				EndIf
				If \Items()\Folder And Depth <= #AssetList_Max_Level
					*Open(Depth) = @\Items()
					Depth + 1
				EndIf
				
				If FoldedLevel >= 0 And \Items()\Level > FoldedLevel
					\Items()\Y = -1
					Continue
				EndIf
				FoldedLevel = -1
				If \Items()\Folder And \Items()\Folded
					FoldedLevel = \Items()\Level
				EndIf
				
				\Items()\Y = Y
				Y + #AssetList_Row_Height
				
				If \Items()\Folder
					TextWidth = AssetList_RowWidth(*GadgetData) - #AssetList_Fold_Width - \Items()\Level * #AssetList_Indent - #AssetList_Count_Width
				Else
					TextWidth = AssetList_RowWidth(*GadgetData) + #AssetList_Margin - \TextX - \Items()\Level * #AssetList_Indent
				EndIf
				TextWidth = Max(TextWidth, 1)
				If \Items()\Text\Width <> TextWidth
					\Items()\Text\Width = TextWidth
					\Items()\Text\Dirty = #True
				EndIf
			Next
			\InternalHeight = Y + #AssetList_Margin
			
			If \VisibleScrollBar = Bool(\InternalHeight > \Height)
				Break
			EndIf
			\VisibleScrollBar = Bool(\InternalHeight > \Height)
		Next
		
		ScrollBar_SetAttribute_Meta(\ScrollBar, #ScrollBar_Maximum, Max(\InternalHeight, 1))
		ScrollBar_SetAttribute_Meta(\ScrollBar, #ScrollBar_PageLength, Max(\Height, 1))
		If Not \VisibleScrollBar
			ScrollBar_SetState_Meta(\ScrollBar, 0)
		Else
			ScrollBar_SetState_Meta(\ScrollBar, \ScrollBar\State)
		EndIf
	EndWith
EndProcedure

Procedure AssetList_LayoutMeta(*GadgetData.AssetListData)
	With *GadgetData
		ScrollBar_ResizeMeta(\ScrollBar, \Width - #AssetList_TrackBarThickness - 2, 2, #AssetList_TrackBarThickness, Max(\Height - 4, 1))
		AssetList_Layout(*GadgetData)
	EndWith
EndProcedure

Procedure AssetList_ItemAt(*GadgetData.AssetListData, X, Y)
	With *GadgetData
		If X < #AssetList_Margin Or X >= #AssetList_Margin + AssetList_RowWidth(*GadgetData)
			ProcedureReturn -1
		EndIf
		Y + \ScrollBar\State
		ForEach \Items()
			If \Items()\Y >= 0 And Y >= \Items()\Y And Y < \Items()\Y + #AssetList_Row_Height
				ProcedureReturn ListIndex(\Items())
			EndIf
		Next
	EndWith
	
	ProcedureReturn -1
EndProcedure

Procedure AssetList_OnFold(*GadgetData.AssetListData, Index, X)
	If SelectElement(*GadgetData\Items(), Index) And *GadgetData\Items()\Folder
		X - #AssetList_Margin - *GadgetData\Items()\Level * #AssetList_Indent
		ProcedureReturn Bool(X >= 0 And X < #AssetList_Fold_Width)
	EndIf
EndProcedure

Procedure AssetList_Step(*GadgetData.AssetListData, From, Direction)
	With *GadgetData
		If From < 0
			If Direction < 0 Or Not FirstElement(\Items())
				ProcedureReturn -1
			EndIf
			If \Items()\Y >= 0
				ProcedureReturn 0
			EndIf
		ElseIf Not SelectElement(\Items(), From)
			ProcedureReturn -1
		EndIf
		
		Repeat
			If Direction < 0
				If Not PreviousElement(\Items())
					ProcedureReturn -1
				EndIf
			ElseIf Not NextElement(\Items())
				ProcedureReturn -1
			EndIf
		Until \Items()\Y >= 0
		
		ProcedureReturn ListIndex(\Items())
	EndWith
EndProcedure

Procedure AssetList_ParentOf(*GadgetData.AssetListData, Index)
	Protected Level
	
	With *GadgetData
		If SelectElement(\Items(), Index)
			Level = \Items()\Level
			While PreviousElement(\Items())
				If \Items()\Folder And \Items()\Level < Level
					ProcedureReturn ListIndex(\Items())
				EndIf
			Wend
		EndIf
	EndWith
	
	ProcedureReturn -1
EndProcedure

Procedure AssetList_SubtreeEnd(*GadgetData.AssetListData, Index)	; the last item of a folder's contents, or the item itself
	Protected Level, Last = Index
	
	With *GadgetData
		If SelectElement(\Items(), Index)
			Level = \Items()\Level
			While NextElement(\Items()) And \Items()\Level > Level
				Last = ListIndex(\Items())
			Wend
		EndIf
	EndWith
	
	ProcedureReturn Last
EndProcedure

Procedure AssetList_Focus(*GadgetData.AssetListData)
	With *GadgetData
		If \State >= 0 And SelectElement(\Items(), \State) And \Items()\Y >= 0
			If \Items()\Y < \ScrollBar\State
				ScrollBar_SetState_Meta(\ScrollBar, \Items()\Y - #AssetList_Margin)
			ElseIf \Items()\Y + #AssetList_Row_Height > \ScrollBar\State + \Height
				ScrollBar_SetState_Meta(\ScrollBar, \Items()\Y + #AssetList_Row_Height + #AssetList_Margin - \Height)
			EndIf
		EndIf
	EndWith
EndProcedure

Procedure AssetList_SetFolded(*GadgetData.AssetListData, Index, Folded)
	With *GadgetData
		If Not SelectElement(\Items(), Index) Or Not \Items()\Folder Or \Items()\Folded = Bool(Folded)
			ProcedureReturn #False
		EndIf
		\Items()\Folded = Bool(Folded)
		
		If Folded And \State > Index And \State <= AssetList_SubtreeEnd(*GadgetData, Index)
			\State = Index
		EndIf
		\HoverItem = -1
		AssetList_Layout(*GadgetData)
	EndWith
	
	ProcedureReturn #True
EndProcedure

Procedure AssetList_Reveal(*GadgetData.AssetListData, Index)	; opens every folder above it
	Protected Parent = AssetList_ParentOf(*GadgetData, Index)
	
	While Parent >= 0
		AssetList_SetFolded(*GadgetData, Parent, #False)
		Parent = AssetList_ParentOf(*GadgetData, Parent)
	Wend
EndProcedure

Procedure AssetList_ToggleFold(*GadgetData.AssetListData, Index)
	Protected State = *GadgetData\State
	
	With *GadgetData
		If Not SelectElement(\Items(), Index)
			ProcedureReturn #False
		EndIf
		If Not AssetList_SetFolded(*GadgetData, Index, 1 - \Items()\Folded)
			ProcedureReturn #False
		EndIf
		If \State <> State
			PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
		EndIf
		PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_AssetListFold, Index)
	EndWith
	
	ProcedureReturn #True
EndProcedure

Procedure AssetList_Pick(*GadgetData.AssetListData, Index)
	With *GadgetData
		If Index > -1 And Index <> \State
			\State = Index
			AssetList_Focus(*GadgetData)
			PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
			ProcedureReturn #True
		EndIf
	EndWith
EndProcedure

;- Renaming
Procedure AssetList_BeginEdit(*GadgetData.AssetListData, Index)
	Protected Event.Event, X.d
	
	With *GadgetData
		If Not \Editable Or \EditItem > -1 Or \Action > #AssetList_Action_None Or Not SelectElement(\Items(), Index) Or \Items()\Fixed
			ProcedureReturn #False
		EndIf
		If \Items()\Y < 0
			AssetList_Reveal(*GadgetData, Index)
			SelectElement(\Items(), Index)
		EndIf
		If Index <> \State
			\State = Index
			PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
		EndIf
		AssetList_Focus(*GadgetData)
		SelectElement(\Items(), Index)
		TextBlock_Ensure(@\Items()\Text)
		
		If \Items()\Folder
			X = #AssetList_Margin + \Items()\Level * #AssetList_Indent + #AssetList_Fold_Width
		Else
			X = \TextX + \Items()\Level * #AssetList_Indent
		EndIf
		\EditItem = Index
		SetProp_(GadgetID(\Gadget), "UITK_KeepKeys", 1)
		String_SetFont_Meta(\String, \Items()\Text\FontID)
		\String\String = \Items()\Text\OriginalText
		String_ProcessString(\String)
		\String\OriginX = \OriginX + X + \Items()\Text\TextX
		\String\OriginY = \OriginY + \Items()\Y - \ScrollBar\State + \Items()\Text\TextY - 2
		\String\Width = Max(\Items()\Text\Width - \Items()\Text\TextX, 8)
		
		Event\EventType = #Focus
		\String\EventHandler(\String, Event)
		StringSetSelection_Meta(\String, 0, Len(\String\String))
	EndWith
	
	ProcedureReturn #True
EndProcedure

Procedure AssetList_EndEdit(*GadgetData.AssetListData, Keep)	; Keep: the typed name goes in, and is reported if it changed
	Protected Event.Event
	
	With *GadgetData
		If \EditItem < 0
			ProcedureReturn #False
		EndIf
		RemoveProp_(GadgetID(\Gadget), "UITK_KeepKeys")
		If \InEditor
			\InEditor = #False
			\EditCursor = #PB_Cursor_Default
			\OriginalVT\SetGadgetAttribute(\this, #PB_Canvas_Cursor, #PB_Cursor_Default)
		EndIf
		
		If Keep And SelectElement(\Items(), \EditItem) And \Items()\Text\OriginalText <> \String\String And Trim(\String\String) <> ""
			\Items()\Text\OriginalText = \String\String
			\Items()\Text\Dirty = #True
			PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_ItemTextChange, \EditItem)
		EndIf
		\EditItem = -1
		
		Event\EventType = #LostFocus
		\String\EventHandler(\String, Event)
	EndWith
	
	ProcedureReturn #True
EndProcedure

Procedure AssetList_EditorEvent(*GadgetData.AssetListData, *Event.Event)	; in the editor's own coordinates
	*Event\MouseX - (*GadgetData\String\OriginX - *GadgetData\OriginX)
	*Event\MouseY - (*GadgetData\String\OriginY - *GadgetData\OriginY)
	ProcedureReturn *GadgetData\String\EventHandler(*GadgetData\String, *Event)
EndProcedure

Procedure AssetList_OverEditor(*GadgetData.AssetListData, X, Y)
	With *GadgetData
		If \EditItem < 0
			ProcedureReturn #False
		EndIf
		X - (\String\OriginX - \OriginX)
		Y - (\String\OriginY - \OriginY)
		ProcedureReturn Bool(X >= 0 And Y >= 0 And X < \String\Width And Y < \String\Height)
	EndWith
EndProcedure

;- Moving
Procedure AssetList_FindMove(*GadgetData.AssetListData, X, Y)	; where the dragged item would go: \MoveTarget, \MovePlace; #False for nowhere
	Protected Target, Part, Last, TargetLevel
	
	With *GadgetData
		\MoveTarget = -1
		\MovePlace = #AssetList_After
		If X < 0 Or Y < 0 Or X >= \Width Or Y >= \Height
			ProcedureReturn #False
		EndIf
		
		Target = AssetList_ItemAt(*GadgetData, #AssetList_Margin, Y)
		If Target < 0
			If Y + \ScrollBar\State >= \InternalHeight - #AssetList_Margin And ListSize(\Items())	; under the last row: the end, at the top level
				ProcedureReturn #True
			EndIf
			ProcedureReturn #False
		EndIf
		
		Last = AssetList_SubtreeEnd(*GadgetData, \DragItem)
		If Target >= \DragItem And Target <= Last
			ProcedureReturn #False
		EndIf
		
		SelectElement(\Items(), Target)
		Part = Y + \ScrollBar\State - \Items()\Y
		If \Items()\Folder
			If Part < #AssetList_Row_Height / 4
				\MovePlace = #AssetList_Before
			ElseIf Part >= #AssetList_Row_Height * 3 / 4 And \Items()\Folded
				\MovePlace = #AssetList_After
			Else
				\MovePlace = #AssetList_Inside
			EndIf
		ElseIf Part < #AssetList_Row_Height / 2
			\MovePlace = #AssetList_Before
		Else
			\MovePlace = #AssetList_After
		EndIf
		TargetLevel = \Items()\Level
		SelectElement(\Items(), \DragItem)
		If TargetLevel = \Items()\Level And ((\MovePlace = #AssetList_Before And Target = Last + 1) Or (\MovePlace = #AssetList_After And AssetList_SubtreeEnd(*GadgetData, Target) = \DragItem - 1))
			ProcedureReturn #False
		EndIf
		\MoveTarget = Target
	EndWith
	
	ProcedureReturn #True
EndProcedure

;- Drawing
Procedure AssetList_DrawRow(*GadgetData.AssetListData, *Item.AssetList_Item, X.d, Y.d, State)
	Protected Width = AssetList_RowWidth(*GadgetData), Height = #AssetList_Row_Height, Bitmap.UITK_BitmapInfo, W.d, H.d, Count.s, Indent = *Item\Level * #AssetList_Indent
	
	With *GadgetData
		If State <> #Cold
			AddPathRoundedBox(X, Y, Width, Height, #AssetList_Row_Radius)
			VectorSourceColor(\ThemeData\ShadeColor[State])
			FillPath()
		EndIf
		
		TextBlock_Ensure(@*Item\Text)
		If *Item\Folder
			VectorSourceColor(\ThemeData\TextColor[#Disabled])
			DrawFold(X + Indent, Y + (Height - #AssetList_Fold_Width) / 2, #AssetList_Fold_Width, *Item\Folded)
			VectorSourceColor(\ThemeData\TextColor[#Cold])
			DrawVectorTextBlock(@*Item\Text, X + Indent + #AssetList_Fold_Width, Y)
			
			Count = Str(*Item\Count)
			VectorFont(\TextBlock\FontID)
			VectorSourceColor(\ThemeData\TextColor[#Disabled])
			MovePathCursor(X + Width - 6 - VectorTextWidth(Count), Y + (Height - VectorTextHeight(Count)) * 0.5)
			DrawVectorText(Count)
		Else
			UITK_GetImageSize(*Item\ImageID, @Bitmap)
			If Bitmap\bmWidth > 0 And Bitmap\bmHeight > 0
				W = #AssetList_Icon_Size
				H = #AssetList_Icon_Size
				If Bitmap\bmWidth > Bitmap\bmHeight
					H = #AssetList_Icon_Size * Bitmap\bmHeight / Bitmap\bmWidth
				Else
					W = #AssetList_Icon_Size * Bitmap\bmWidth / Bitmap\bmHeight
				EndIf
				MovePathCursor(X + Indent + #AssetList_Fold_Width + (#AssetList_Icon_Size - W) * 0.5, Y + (Height - H) * 0.5)
				DrawVectorImage(*Item\ImageID, 255, W, H)
			EndIf
			VectorSourceColor(\ThemeData\TextColor[#Cold])
			DrawVectorTextBlock(@*Item\Text, X - #AssetList_Margin + \TextX + Indent, Y)
		EndIf
	EndWith
EndProcedure

Procedure AssetList_DrawMove(*GadgetData.AssetListData)
	Protected X.d, Y.d, Width.d, Level, Last
	
	With *GadgetData
		X = \OriginX + #AssetList_Margin
		Width = AssetList_RowWidth(*GadgetData)
		If \MoveTarget < 0
			Y = \OriginY + \InternalHeight - #AssetList_Margin - \ScrollBar\State
		Else
			SelectElement(\Items(), \MoveTarget)
			Level = \Items()\Level
			Y = \OriginY + \Items()\Y - \ScrollBar\State
			If \MovePlace = #AssetList_Inside
				AddPathRoundedBox(X + 1, Y + 1, Width - 2, #AssetList_Row_Height - 2, #AssetList_Row_Radius)
				VectorSourceColor(\ThemeData\LineColor[#Hot])
				StrokePath(2)
				ProcedureReturn
			EndIf
			If \MovePlace = #AssetList_After
				Last = AssetList_SubtreeEnd(*GadgetData, \MoveTarget)
				While Last > \MoveTarget And SelectElement(\Items(), Last) And \Items()\Y < 0
					Last - 1
				Wend
				SelectElement(\Items(), Last)
				Y = \OriginY + \Items()\Y + #AssetList_Row_Height - \ScrollBar\State
			EndIf
			X + Level * #AssetList_Indent
			Width - Level * #AssetList_Indent
		EndIf
		MovePathCursor(X, Y)
		AddPathLine(X + Width, Y)
		VectorSourceColor(\ThemeData\LineColor[#Hot])
		StrokePath(2)
	EndWith
EndProcedure

Procedure AssetList_Redraw(*GadgetData.AssetListData)
	Protected Top, Index, State, Y.d, MoveShown
	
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
		MoveShown = Bool(\Action = #AssetList_Action_Drag And AssetList_FindMove(*GadgetData, \DragX, \DragY))
		
		ForEach \Items()
			If \Items()\Y < 0
				Continue
			EndIf
			Y = \OriginY + \Items()\Y - Top
			If Y + #AssetList_Row_Height <= \OriginY Or Y >= \OriginY + \Height
				Continue
			EndIf
			
			Index = ListIndex(\Items())
			If Index = \State
				State = #Hot
			ElseIf Index = \HoverItem And \Action = #AssetList_Action_None
				State = #Warm
			Else
				State = #Cold
			EndIf
			
			AssetList_DrawRow(*GadgetData, @\Items(), \OriginX + #AssetList_Margin, Y, State)
			
			If \Action = #AssetList_Action_Drag And Index = \DragItem
				AddPathRoundedBox(\OriginX + #AssetList_Margin + 1, Y + 1, AssetList_RowWidth(*GadgetData) - 2, #AssetList_Row_Height - 2, #AssetList_Row_Radius)
				VectorSourceColor(\ThemeData\LineColor[#Hot])
				StrokePath(2)
			EndIf
		Next
		
		If MoveShown
			AssetList_DrawMove(*GadgetData)
		EndIf
		
		If \EditItem > -1
			SaveVectorState()
			\String\Redraw(\String)
			RestoreVectorState()
		EndIf
		
		If \VisibleScrollBar
			\ScrollBar\Redraw(\ScrollBar)
		EndIf
	EndWith
EndProcedure

;- Dragging
Procedure AssetList_Capture(*GadgetData.AssetListData, State)	; held across other windows, the preview's included, until the button comes up
	CompilerIf #PB_Compiler_OS = #PB_OS_Windows
		If State
			SetCapture_(GadgetID(*GadgetData\Gadget))
		ElseIf GetCapture_() = GadgetID(*GadgetData\Gadget)
			ReleaseCapture_()
		EndIf
	CompilerEndIf
EndProcedure

Procedure AssetList_ShowDragImage(*GadgetData.AssetListData)
	CompilerIf #PB_Compiler_OS = #PB_OS_Windows
		Protected Scale.d = CanvasScale(*GadgetData\Gadget), Width, Height = #AssetList_Row_Height
		
		With *GadgetData
			If SelectElement(\Items(), \DragItem) = 0
				ProcedureReturn
			EndIf
			Width = AssetList_RowWidth(*GadgetData)
			
			\DragImage = CreateImage(#PB_Any, Round(Width * Scale, #PB_Round_Up), Round(Height * Scale, #PB_Round_Up), 32)
			If \DragImage = 0
				ProcedureReturn
			EndIf
			
			If StartVectorDrawing(ImageVectorOutput(\DragImage))
				ScaleCoordinates(Scale, Scale)
				AddPathBox(0, 0, Width, Height)
				VectorSourceColor(\ThemeData\ShadeColor[#Cold])
				FillPath()
				MeasuringDepth + 1
				AssetList_DrawRow(*GadgetData, @\Items(), 0, 0, #Hot)
				MeasuringDepth - 1
				StopVectorDrawing()
			EndIf
			
			ADND_OffsetX = #AssetList_Margin - \DragOriginX
			ADND_OffsetY = \Items()\Y - \ScrollBar\State - \DragOriginY
			ADND_ShowPreview(ImageID(\DragImage))
		EndWith
	CompilerEndIf
EndProcedure

Procedure AssetList_HideDragImage(*GadgetData.AssetListData)
	CompilerIf #PB_Compiler_OS = #PB_OS_Windows
		If *GadgetData\DragImage
			ADND_HidePreview()
			FreeImage(*GadgetData\DragImage)
			*GadgetData\DragImage = 0
		EndIf
	CompilerEndIf
EndProcedure

Procedure AssetList_Cancel(*GadgetData.AssetListData)
	With *GadgetData
		If \Action = #AssetList_Action_Drag
			PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_AssetListCancel, \DragItem)
		EndIf
		If \Action > #AssetList_Action_None
			\Action = #AssetList_Action_None
			AssetList_Capture(*GadgetData, #False)
			AssetList_HideDragImage(*GadgetData)
		EndIf
	EndWith
EndProcedure

;- Events
Procedure AssetList_EventHandler(*GadgetData.AssetListData, *Event.Event)
	Protected Redraw, HoverItem = -1, ScrollBar, Item, Cursor = *GadgetData\EditCursor
	
	With *GadgetData
		If \EditItem > -1 And \String\Selecting And (*Event\EventType = #MouseMove Or *Event\EventType = #LeftButtonUp)
			Redraw = AssetList_EditorEvent(*GadgetData, *Event)
			If Redraw
				RedrawObject()
			EndIf
			ProcedureReturn Redraw
		EndIf
		
		Select *Event\EventType
			Case #MouseLeave ;{
				If \HoverItem > -1 And \Action = #AssetList_Action_None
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
				
				If \Action = #AssetList_Action_Press
					If Abs(*Event\MouseX - \DragOriginX) > #AssetList_Drag_Distance Or Abs(*Event\MouseY - \DragOriginY) > #AssetList_Drag_Distance
						\Action = #AssetList_Action_Drag
						PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_AssetListDrag, \DragItem)
						AssetList_ShowDragImage(*GadgetData)
						Redraw = #True
					EndIf
				EndIf
				
				If \Action = #AssetList_Action_Drag
					\DragX = *Event\MouseX
					\DragY = *Event\MouseY
					If \VisibleScrollBar And \DragX >= 0 And \DragX < \Width
						If \DragY >= 0 And \DragY < #AssetList_Scroll_Zone
							ScrollBar_SetState_Meta(\ScrollBar, \ScrollBar\State - #AssetList_Row_Height / 2)
						ElseIf \DragY < \Height And \DragY >= \Height - #AssetList_Scroll_Zone
							ScrollBar_SetState_Meta(\ScrollBar, \ScrollBar\State + #AssetList_Row_Height / 2)
						EndIf
					EndIf
					PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_AssetListDragMove, \DragItem)
					Cursor = #PB_Cursor_Hand
					Redraw = #True
				ElseIf \Action = #AssetList_Action_None
					If \VisibleScrollBar And (*Event\MouseX >= \ScrollBar\OriginX Or \ScrollBar\Drag)
						Redraw | ScrollBar_EventHandler(\ScrollBar, *Event)
						ScrollBar = #True
					Else
						HoverItem = AssetList_ItemAt(*GadgetData, *Event\MouseX, *Event\MouseY)
					EndIf
					
					If \ScrollBar\MouseState And ScrollBar = #False And \ScrollBar\Drag = #False
						\ScrollBar\MouseState = #Cold
						Redraw = #True
					EndIf
					
					If \HoverItem <> HoverItem
						\HoverItem = HoverItem
						Redraw = #True
					EndIf
					
					\InEditor = AssetList_OverEditor(*GadgetData, *Event\MouseX, *Event\MouseY)
					If \InEditor
						Cursor = #PB_Cursor_IBeam
					EndIf
				EndIf
				;}
			Case #LeftButtonDown ;{
				If Not AssetList_OverEditor(*GadgetData, *Event\MouseX, *Event\MouseY)
					Redraw = AssetList_EndEdit(*GadgetData, #True)
				EndIf
				If \EditItem > -1
					Redraw = AssetList_EditorEvent(*GadgetData, *Event)
				ElseIf \ScrollBar\MouseState
					Redraw | ScrollBar_EventHandler(\ScrollBar, *Event)
				Else
					Item = AssetList_ItemAt(*GadgetData, *Event\MouseX, *Event\MouseY)
					If Item > -1
						If AssetList_OnFold(*GadgetData, Item, *Event\MouseX)
							Redraw | AssetList_ToggleFold(*GadgetData, Item)
						ElseIf SelectElement(\Items(), Item) And \Items()\Fixed
							Redraw | AssetList_Pick(*GadgetData, Item)
						Else
							Redraw | AssetList_Pick(*GadgetData, Item)
							\Action = #AssetList_Action_Press
							\DragItem = Item
							\DragOriginX = *Event\MouseX
							\DragOriginY = *Event\MouseY
							AssetList_Capture(*GadgetData, #True)
						EndIf
					EndIf
				EndIf
				;}
			Case #LeftButtonUp ;{
				If \Action = #AssetList_Action_Drag
					\DropX = *Event\MouseX
					\DropY = *Event\MouseY
					If \DropX >= 0 And \DropY >= 0 And \DropX < \Width And \DropY < \Height
						If AssetList_FindMove(*GadgetData, \DropX, \DropY)
							PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_AssetListMove, \DragItem)
						Else
							PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_AssetListCancel, \DragItem)
						EndIf
					Else
						PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_AssetListDrop, \DragItem)
					EndIf
					Redraw = #True
				EndIf
				
				If \Action > #AssetList_Action_None
					\Action = #AssetList_Action_None
					AssetList_Capture(*GadgetData, #False)
					AssetList_HideDragImage(*GadgetData)
				EndIf
				
				If \ScrollBar\Drag
					Redraw | ScrollBar_EventHandler(\ScrollBar, *Event)
				EndIf
				;}
			Case #LeftDoubleClick ;{
				Item = AssetList_ItemAt(*GadgetData, *Event\MouseX, *Event\MouseY)
				If AssetList_OverEditor(*GadgetData, *Event\MouseX, *Event\MouseY)
					Item = -1
				EndIf
				If Item > -1 And SelectElement(\Items(), Item)
					If \Items()\Folder
						If Not AssetList_OnFold(*GadgetData, Item, *Event\MouseX)	; the arrow's own clicks fold it already
							Redraw | AssetList_ToggleFold(*GadgetData, Item)
						EndIf
					Else
						PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_AssetListOpen, Item)
					EndIf
				EndIf
				;}
			Case #RightButtonDown ;{
				Redraw = AssetList_EndEdit(*GadgetData, #True)
				If \Action = #AssetList_Action_Drag
					Redraw = #True
				EndIf
				AssetList_Cancel(*GadgetData)
				
				If Not \ScrollBar\MouseState
					Item = AssetList_ItemAt(*GadgetData, *Event\MouseX, *Event\MouseY)
					If Item > -1
						Redraw | AssetList_Pick(*GadgetData, Item)
						PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_ItemRightClick, Item)
					EndIf
				EndIf
				;}
			Case #LostFocus ;{
				Redraw = AssetList_EndEdit(*GadgetData, #True)
				If \Action = #AssetList_Action_Drag
					Redraw = #True
				EndIf
				AssetList_Cancel(*GadgetData)
				;}
			Case #KeyDown ;{
				If \EditItem > -1
					Select *Event\Param
						Case #PB_Shortcut_Return
							Redraw = AssetList_EndEdit(*GadgetData, #True)
						Case #PB_Shortcut_Escape
							Redraw = AssetList_EndEdit(*GadgetData, #False)
						Default
							Redraw = AssetList_EditorEvent(*GadgetData, *Event)
					EndSelect
				ElseIf \Action > #AssetList_Action_None
					If *Event\Param = #PB_Shortcut_Escape
						If \Action = #AssetList_Action_Drag
							Redraw = #True
						EndIf
						AssetList_Cancel(*GadgetData)
					EndIf
				Else
					Select *Event\Param
						Case #PB_Shortcut_Up
							Redraw | AssetList_Pick(*GadgetData, AssetList_Step(*GadgetData, \State, -1))
						Case #PB_Shortcut_Down
							Redraw | AssetList_Pick(*GadgetData, AssetList_Step(*GadgetData, \State, 1))
						Case #PB_Shortcut_Left
							If SelectElement(\Items(), \State)
								If \Items()\Folder And Not \Items()\Folded
									Redraw | AssetList_ToggleFold(*GadgetData, \State)
								Else
									Redraw | AssetList_Pick(*GadgetData, AssetList_ParentOf(*GadgetData, \State))
								EndIf
							EndIf
						Case #PB_Shortcut_Right
							If SelectElement(\Items(), \State) And \Items()\Folder
								If \Items()\Folded
									Redraw | AssetList_ToggleFold(*GadgetData, \State)
								Else
									Redraw | AssetList_Pick(*GadgetData, AssetList_Step(*GadgetData, \State, 1))
								EndIf
							EndIf
						Case #PB_Shortcut_F2
							Redraw | AssetList_BeginEdit(*GadgetData, \State)
						Case #PB_Shortcut_Return
							If SelectElement(\Items(), \State)
								If \Items()\Folder
									Redraw | AssetList_ToggleFold(*GadgetData, \State)
								Else
									PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_AssetListOpen, \State)
								EndIf
							EndIf
					EndSelect
				EndIf
				;}
			Case #MouseWheel ;{
				Redraw = AssetList_EndEdit(*GadgetData, #True)
				If \VisibleScrollBar
					ScrollBar_SetState_Meta(\ScrollBar, \ScrollBar\State - *Event\Param * #AssetList_Row_Height * 1.5)
					If \Action = #AssetList_Action_None
						\HoverItem = AssetList_ItemAt(*GadgetData, *Event\MouseX, *Event\MouseY)
					EndIf
					Redraw = #True
				EndIf
				;}
			Default ;{ typed text and the focus belong to the editor while it's open
				If \EditItem > -1
					Redraw = AssetList_EditorEvent(*GadgetData, *Event)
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
Procedure AssetList_AddItem(*This.PB_Gadget, Position.l, *Text, ImageID, Flags.l)
	Protected *GadgetData.AssetListData = *this\vt, *NewItem.AssetList_Item, Result
	
	With *GadgetData
		AssetList_Cancel(*GadgetData)
		AssetList_EndEdit(*GadgetData, #False)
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
		
		*NewItem\Folder = Bool(Flags & #AssetList_Folder)
		*NewItem\Fixed = Bool(Flags & #AssetList_Fixed)
		*NewItem\Level = Clamp(Flags & #AssetList_LevelMask, 0, #AssetList_Max_Level)
		*NewItem\ImageID = ImageID
		*NewItem\Text\OriginalText = PeekGadgetText(*Text)
		*NewItem\Text\LineLimit = 1
		*NewItem\Text\VAlign = #VAlignCenter
		*NewItem\Text\Height = #AssetList_Row_Height
		*NewItem\Text\Width = -1
		If *NewItem\Folder
			*NewItem\Text\FontID = AssetList_FolderFont
		Else
			*NewItem\Text\FontID = \TextBlock\FontID
		EndIf
		*NewItem\Text\Dirty = #True
		
		AssetList_Layout(*GadgetData)
		RedrawObject()
	EndWith
	
	ProcedureReturn Result
EndProcedure

Procedure AssetList_RemoveItem(*This.PB_Gadget, Position.l)
	Protected *GadgetData.AssetListData = *this\vt
	
	With *GadgetData
		If Position < 0 Or Not SelectElement(\Items(), Position)
			ProcedureReturn #False
		EndIf
		
		AssetList_Cancel(*GadgetData)
		AssetList_EndEdit(*GadgetData, #False)
		SelectElement(\Items(), Position)
		DeleteElement(\Items())
		\State = IndexAfterRemove(\State, Position)
		\HoverItem = -1
		
		AssetList_Layout(*GadgetData)
		RedrawObject()
	EndWith
	
	ProcedureReturn #True
EndProcedure

Procedure AssetList_CountItem(*this.PB_Gadget)
	Protected *GadgetData.AssetListData = *this\vt
	ProcedureReturn ListSize(*GadgetData\Items())
EndProcedure

Procedure AssetList_ClearItems(*this.PB_Gadget)
	Protected *GadgetData.AssetListData = *this\vt
	
	With *GadgetData
		AssetList_Cancel(*GadgetData)
		AssetList_EndEdit(*GadgetData, #False)
		ClearList(\Items())
		\State = -1
		\HoverItem = -1
		
		ScrollBar_SetState_Meta(\ScrollBar, 0)
		AssetList_Layout(*GadgetData)
		RedrawObject()
	EndWith
EndProcedure

Procedure.s AssetList_GetItemText(*this.PB_Gadget, Position.l, Column.l)
	Protected *GadgetData.AssetListData = *this\vt
	
	If Position >= 0 And SelectElement(*GadgetData\Items(), Position)
		ProcedureReturn *GadgetData\Items()\Text\OriginalText
	EndIf
	
	ProcedureReturn ""
EndProcedure

Procedure AssetList_SetItemText(*this.PB_Gadget, Position.l, *Text, Column.l)
	Protected *GadgetData.AssetListData = *this\vt
	
	With *GadgetData
		If Position >= 0 And SelectElement(\Items(), Position)
			\Items()\Text\OriginalText = PeekGadgetText(*Text)
			\Items()\Text\Dirty = #True
			RedrawObject()
		EndIf
	EndWith
EndProcedure

Procedure AssetList_GetItemData(*this.PB_Gadget, Position.l)
	Protected *GadgetData.AssetListData = *this\vt
	
	If Position >= 0 And SelectElement(*GadgetData\Items(), Position)
		ProcedureReturn *GadgetData\Items()\Data
	EndIf
	
	ProcedureReturn 0
EndProcedure

Procedure AssetList_SetItemData(*this.PB_Gadget, Position.l, *Data)
	Protected *GadgetData.AssetListData = *this\vt
	
	If Position >= 0 And SelectElement(*GadgetData\Items(), Position)
		*GadgetData\Items()\Data = *Data
	EndIf
EndProcedure

Procedure AssetList_SetItemImage(*this.PB_Gadget, Position.l, ImageID)
	Protected *GadgetData.AssetListData = *this\vt
	
	With *GadgetData
		If Position >= 0 And SelectElement(\Items(), Position)
			\Items()\ImageID = ImageID
			AssetList_Layout(*GadgetData)							; the first icon moves every text along
			RedrawObject()
		EndIf
	EndWith
EndProcedure

Procedure AssetList_GetItemImage(*this.PB_Gadget, Position.l)
	Protected *GadgetData.AssetListData = *this\vt
	
	If Position >= 0 And SelectElement(*GadgetData\Items(), Position)
		ProcedureReturn *GadgetData\Items()\ImageID
	EndIf
	
	ProcedureReturn 0
EndProcedure

Procedure AssetList_SetState(*this.PB_Gadget, State)
	Protected *GadgetData.AssetListData = *this\vt
	
	With *GadgetData
		AssetList_EndEdit(*GadgetData, #True)
		\State = Clamp(State, -1, ListSize(\Items()) - 1)
		If \State >= 0 And SelectElement(\Items(), \State) And \Items()\Y < 0
			AssetList_Reveal(*GadgetData, \State)
		EndIf
		AssetList_Focus(*GadgetData)
		RedrawObject()
	EndWith
EndProcedure

Procedure AssetList_GetItemAttribute(*this.PB_Gadget, Position.l, Attribute.l)
	Protected *GadgetData.AssetListData = *this\vt
	
	With *GadgetData
		If Position >= 0 And SelectElement(\Items(), Position)
			Select Attribute
				Case #Attribute_AssetList_Folded
					ProcedureReturn \Items()\Folded
				Case #Attribute_AssetList_Folder
					ProcedureReturn \Items()\Folder
				Case #Attribute_AssetList_Level
					ProcedureReturn \Items()\Level
				Case #Attribute_AssetList_Count
					ProcedureReturn \Items()\Count
			EndSelect
		EndIf
	EndWith
	
	ProcedureReturn 0
EndProcedure

Procedure AssetList_SetItemAttribute(*this.PB_Gadget, Position.l, Attribute.l, Value.l)
	Protected *GadgetData.AssetListData = *this\vt
	
	If Attribute = #Attribute_AssetList_Folded
		AssetList_EndEdit(*GadgetData, #True)
		If AssetList_SetFolded(*GadgetData, Position, Value)
			RedrawObject()
		EndIf
	EndIf
EndProcedure

Procedure AssetList_GetAttribute(*This.PB_Gadget, Attribute)
	Protected *GadgetData.AssetListData = *this\vt
	
	With *GadgetData
		Select Attribute
			Case #Attribute_AssetList_DragX
				ProcedureReturn \DragX
			Case #Attribute_AssetList_DragY
				ProcedureReturn \DragY
			Case #Attribute_AssetList_DropX
				ProcedureReturn \DropX
			Case #Attribute_AssetList_DropY
				ProcedureReturn \DropY
			Case #Attribute_AssetList_HoverItem
				ProcedureReturn \HoverItem
			Case #Attribute_AssetList_MoveTarget
				ProcedureReturn \MoveTarget
			Case #Attribute_AssetList_MovePlace
				ProcedureReturn \MovePlace
			Case #Attribute_AssetList_EditItem
				ProcedureReturn \EditItem
		EndSelect
	EndWith
	
	ProcedureReturn Default_GetAttribute(*This, Attribute)
EndProcedure

Procedure AssetList_SetAttribute(*This.PB_Gadget, Attribute.l, Value)
	Protected *GadgetData.AssetListData = *this\vt
	
	If Attribute = #Attribute_AssetList_EditItem
		If Value < 0
			AssetList_EndEdit(*GadgetData, #True)
		Else
			AssetList_EndEdit(*GadgetData, #True)
			AssetList_BeginEdit(*GadgetData, Value)
		EndIf
		RedrawObject()
	Else
		Default_SetAttribute(*This, Attribute, Value)
	EndIf
EndProcedure

;- Gadget
Procedure AssetList_Resize(*This.PB_Gadget, x.l, y.l, Width.l, Height.l)
	Protected *GadgetData.AssetListData = *this\vt
	
	*this\VT = *GadgetData\OriginalVT
	ResizeGadget(*GadgetData\Gadget, x, y, Width, Height)
	*this\VT = *GadgetData
	
	With *GadgetData
		AssetList_EndEdit(*GadgetData, #True)
		\Width = GadgetWidth(\Gadget)
		\Height = GadgetHeight(\Gadget)
		AssetList_LayoutMeta(*GadgetData)
		RedrawObject()
	EndWith
EndProcedure

Procedure AssetList_Free(*this.PB_Gadget)
	Protected *GadgetData.AssetListData = *this\vt
	
	AssetList_Capture(*GadgetData, #False)
	AssetList_HideDragImage(*GadgetData)
	If *GadgetData\EditItem > -1
		RemoveProp_(GadgetID(*GadgetData\Gadget), "UITK_KeepKeys")
	EndIf
	FreeStructureX(*GadgetData\ScrollBar)
	InlineEditor_Free(*GadgetData\String)
	
	ProcedureReturn Default_FreeGadget(*this)
EndProcedure

Procedure AssetList_Meta(*GadgetData.AssetListData, *ThemeData, Gadget, x, y, Width, Height, Flags)
	*GadgetData\ThemeData = *ThemeData
	InitializeObject(AssetList)
	
	With *GadgetData
		\VT\GetGadgetState = @Default_GetState()
		\VT\SetGadgetState = @AssetList_SetState()
		\VT\AddGadgetItem3 = @AssetList_AddItem()
		\VT\RemoveGadgetItem = @AssetList_RemoveItem()
		\VT\CountGadgetItems = @AssetList_CountItem()
		\VT\ClearGadgetItemList = @AssetList_ClearItems()
		\VT\GetGadgetItemText = @AssetList_GetItemText()
		\VT\SetGadgetItemText = @AssetList_SetItemText()
		\VT\GetGadgetItemData = @AssetList_GetItemData()
		\VT\SetGadgetItemData = @AssetList_SetItemData()
		\VT\SetGadgetItemImage = @AssetList_SetItemImage()
		\VT\GetGadgetItemImage = @AssetList_GetItemImage()
		\VT\GetGadgetItemAttribute2 = @AssetList_GetItemAttribute()
		\VT\SetGadgetItemAttribute2 = @AssetList_SetItemAttribute()
		\VT\GetGadgetAttribute = @AssetList_GetAttribute()
		\VT\SetGadgetAttribute = @AssetList_SetAttribute()
		\VT\ResizeGadget = @AssetList_Resize()
		\VT\FreeGadget = @AssetList_Free()
		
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
		\MoveTarget = -1
		\EditItem = -1
		\Editable = Bool(Flags & #Editable)
		If \Editable
			\String = InlineEditor_Create(*GadgetData, *ThemeData, \Width, 20, #HAlignLeft)	; its caret is a child gadget: the canvas is a container
			String_SupportedEvents()
			CloseGadgetList()
		EndIf
		
		AllocateStructureX(\ScrollBar, ScrollBarData)
		ScrollBar_Meta(\ScrollBar, *ThemeData, -1, 0, 0, #AssetList_TrackBarThickness, #AssetList_TrackBarThickness, 0, 1, 1, #Gadget_Vertical | #Gadget_Meta)
		
		AssetList_LayoutMeta(*GadgetData)
	EndWith
EndProcedure

Procedure AssetListItemAt(Gadget, x, y)
	Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.AssetListData
	
	If *this = 0
		ProcedureReturn -1
	EndIf
	*GadgetData = *this\vt
	If y < 0 Or y >= *GadgetData\Height
		ProcedureReturn -1
	EndIf
	ProcedureReturn AssetList_ItemAt(*GadgetData, x, y)
EndProcedure

Procedure AssetList(Gadget, x, y, Width, Height, Flags = #Default)
	Protected Result, *this.PB_Gadget, *GadgetData.AssetListData, *ThemeData
	
	Result = CanvasGadget(Gadget, x, y, Width, Height, #PB_Canvas_Keyboard | (Bool(Flags & #Editable) * #PB_Canvas_Container))
	
	If Result
		CreateGadgetObject(AssetListData)
		AssetList_Meta(*GadgetData, *ThemeData, Gadget, x, y, Width, Height, Flags)
		
		RedrawObject()
	EndIf
	
	ProcedureReturn Result
EndProcedure