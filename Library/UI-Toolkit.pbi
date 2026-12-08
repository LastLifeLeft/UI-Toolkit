DeclareModule UITK
	;{ Public variables, structures and constants
	#Version = 110	; 1.10, as #PB_Compiler_Version
	
	EnumerationBinary ; Gadget flags
					  ; General
		#Default
		#HAlignCenter									; Center text
		#HAlignLeft										; Align text left
		#HAlignRight									; Align text right
		#VAlignTop										; Align text top
		#VAlignCenter									; Center text
		#VAlignBottom									; Align text bottom
		#Border											; Draw a border around the gadget
		#DarkMode										; Use the dark color scheme
		#LightMode										; Use the light color scheme
		#ReOrder										; Allow user to reorder items by dragging them around the gadget. Mutually exclusive with #Drag.
		#Drag											; Enable drag from this gadget. Mutually exclusive with #ReOrder.
		#Editable										; 
		#MultiSelect									; Allow several items to be selected at once (ctrl / shift click), like #PB_ListView_Multiselect
		#Container										; The gadget will behave as a container
		
		; Window flags
		#Window_MinimizeButton
		#Window_CloseButton
		#Window_MaximizeButton
		#Window_Sizable
		#Window_ScreenCentered
		#Window_Invisible
		
		; Special
		#Button_Toggle									; Creates a toggle button: one click pushes it, another will release it.
		#Gadget_Vertical								; scrollbar/trackbar/... is vertical (instead of horizontal, which is the default).
		#TrackBar_ShowState								; Display the numerical state on the trackbar
		#Tree_NoLine
		#Tree_StraightLine
		#ParameterList_Header							; Give the ParameterList a band of column titles, which its rules can also be dragged from
		
		; DoNotUse
		#Gadget_Meta
	EndEnumeration
	
	#Tree_DotLine = 0
	
	#WindowBarHeight = 30
	
	Enumeration 5000 ; Gadget attributes
		#ScrollBar_Minimum
		#ScrollBar_Maximum	
		#ScrollBar_PageLength
		#ScrollBar_ScrollStep
		
		#ScrollArea_InnerWidth
		#ScrollArea_InnerHeight
		#ScrollArea_X		
		#ScrollArea_Y		
		#ScrollArea_ScrollStep
		
		#PropertyBox_Title
		#PropertyBox_Text
		#PropertyBox_TextNumerical
		#PropertyBox_Combo
		#PropertyBox_Color
		#PropertyBox_CheckBox
		#PropertyBox_Font							; PropertyBox row: font picker - opens FontRequester, family in the value text, size/style in the attributes below
		
		#Toolbar_DefaultButton							; ToolBar item: a plain push button (also used when the AddGadgetItem flag is 0)
		#ToolBar_Toggle									; ToolBar item: a sticky toggle button (passed as the AddGadgetItem flag)
		#ToolBar_Separator								; ToolBar item: a separator line
		#ToolBar_ModeButton								; ToolBar item: a split button - the icon side cycles through modes, the chevron side lists them (see ToolBarAddMode)
		
		#Attribute_ItemHeight
		#Attribute_ItemWidth
		#Attribute_CornerRadius
		#Attribute_Border
		#Attribute_TextScale
		#Attribute_TextVerticalAlignment
		#Attribute_TextHorizontalAlignment
		#Attribute_SortItems
		#Attribute_CornerType
		#Attribute_TextSelectionPosition
		#Attribute_TextSelectionLength
		#Attribute_TextCaretPosition		; String gadget: caret position, in characters (read only)
		
		#TrackBar_Scale
		
		#Attribute_Library_SectionHeight
		#Attribute_Library_ItemWidth
		#Attribute_Tree_ItemDepth
		#Attribute_Tree_Folded					; Tree item: branch closed, its subtree hidden (read/write)
		#Attribute_Tree_ChildCount				; Tree item: items held below it, at any depth (read only)
		#Attribute_Tree_ScreenRow				; Tree item: which drawn row it is, -1 when folded away (read only)
		#Attribute_PropertyBox_FontSize			; #PropertyBox_Font row: point size (read/write)
		#Attribute_PropertyBox_FontStyle		; #PropertyBox_Font row: #PB_Font_* style bits (read/write)
		#Attribute_PropertyBox_Arrows			; PropertyBox row: a left and a right arrow at the end of its value cell, which post #EventType_PropertyBoxArrow (read/write)
		#Attribute_PropertyBox_ArrowsEnabled	; PropertyBox row: which of its arrows can be clicked - 1 the left, 2 the right (read/write)
		#Attribute_VerticalList_HoverRow		; VerticalList gadget: the row under the pointer, -1 for none (read only)
		#Attribute_PropertyBox_EditRow			; PropertyBox gadget: the row the open editor is on, -1 for none (read only)
		
		CompilerIf Defined(EnableParameterList, #PB_Module)
			#Attribute_ParameterList_Kind			; ParameterList item: #ParameterList_Value, _Group or _Branch (read/write)
			#Attribute_ParameterList_Depth			; ParameterList item: how deep it sits, 0 at the top (read only)
			#Attribute_ParameterList_Folded			; ParameterList item: subtree hidden (read/write)
			#Attribute_ParameterList_Editable		; ParameterList item: one bit per column, bit 0 the first cell (read/write)
			#Attribute_ParameterList_Removable		; ParameterList item: shows a cross on hover (read/write)
			#Attribute_ParameterList_Faulty			; ParameterList item: the reading is a complaint, not a number (read/write)
			#Attribute_ParameterList_Adder			; ParameterList item: a group row that carries a plus (read/write)
			#Attribute_ParameterList_ChildCount		; ParameterList item: rows held below it, at any depth (read only)
			#Attribute_ParameterList_ScreenRow		; ParameterList item: which drawn row it is, -1 when folded away (read only)
			#Attribute_ParameterList_ColumnWidth	; ParameterList COLUMN: its width in pixels, as PB's own #PB_ListIcon_ColumnWidth is addressed (read/write)
			#Attribute_ParameterList_ColumnRole		; ParameterList COLUMN: #ParameterList_Tree, _Cell or _Derived (read/write)
			#Attribute_ParameterList_NameWidth		; ParameterList gadget: the FIRST column, in pixels (read/write)
			#Attribute_ParameterList_ValueWidth		; ParameterList gadget: the LAST column, in pixels (read/write)
			#Attribute_ParameterList_ColumnCount	; ParameterList gadget: how many columns it has (read only)
			#Attribute_ParameterList_StretchColumn	; ParameterList gadget: the column that absorbs the slack, -1 for the last (read/write)
			#Attribute_ParameterList_ClickedColumn	; ParameterList gadget: the title the last #EventType_ParameterColumnClick came from (read only)
			#Attribute_ParameterList_EditedRow		; ParameterList gadget: the row the last commit came from (read/write)
			#Attribute_ParameterList_EditedColumn	; ParameterList gadget: the column it came from (read/write)
			#Attribute_ParameterList_HoverRow		; ParameterList gadget: the row under the pointer, -1 for none (read only)
			#Attribute_ParameterList_HoverColumn	; ParameterList gadget: the column under it, -1 for none (read only)
			#Attribute_ParameterList_EditingRow		; ParameterList gadget: the row the open editor is on, -1 for none (read only)
			#Attribute_ParameterList_EditingColumn	; ParameterList gadget: the column the open editor is on, -1 for none (read only)
		CompilerEndIf
		
		CompilerIf Defined(EnableLayerList, #PB_Module)
			#Attribute_LayerList_Visible			; LayerList item: this row's own eye state (read/write)
			#Attribute_LayerList_EffectiveVisible	; LayerList item: own eye AND the group's, ie. does it show through (read only)
			#Attribute_LayerList_Folded				; LayerList item: group folded, children hidden (read/write, groups only)
			#Attribute_LayerList_IsChild			; LayerList item: #True when the row sits inside another (read only)
			#Attribute_LayerList_Depth				; LayerList item: how deep it sits, 0 at the top (read only)
			#Attribute_LayerList_ScreenRow			; LayerList item: which drawn row it is, -1 when folded away (read only)
			#Attribute_LayerList_Parent				; LayerList item: list index of the owning group, -1 for a group (read only)
			#Attribute_LayerList_ChildCount			; LayerList item: children held by the group (read only)
			#Attribute_LayerList_Locked				; LayerList item: this row's own padlock (read/write)
			#Attribute_LayerList_EditedRow			; LayerList gadget: the row the last rename came from, -1 before any (read only)
		CompilerEndIf
		
		CompilerIf Defined(EnableTimeline, #PB_Module)
			#Attribute_TimeLine_Duration			; TimeLine gadget: how many time units long it is (read/write)
			#Attribute_TimeLine_FixedDuration		; TimeLine gadget: the length is final - blocks clamp to it at the far end, the way they already do at zero, and nothing can stretch it (read/write)
			#Attribute_TimeLine_Zoom				; TimeLine gadget: rung of the zoom ladder, 0 the widest (read/write)
			#Attribute_TimeLine_Scroll				; TimeLine gadget: leftmost visible time unit (read/write)
			#Attribute_TimeLine_PlayerPosition		; TimeLine gadget: the playhead, in time units (read/write)
			#Attribute_TimeLine_HoverItem			; TimeLine gadget: line under the pointer, -1 for none (read only)
			#Attribute_TimeLine_FitZoom				; TimeLine gadget: the closest zoom rung that still shows the whole duration (read only)
			#Attribute_TimeLine_Folded				; TimeLine item: sub-rows hidden; a line with none never folds (read/write)
			#Attribute_TimeLine_SubRows				; TimeLine item: bands the line grows by when unfolded (read only)
			#Attribute_TimeLine_BlockCount			; TimeLine item: blocks sitting on the line (read only)
			#Attribute_TimeLine_Indent				; TimeLine item: steps its label is indented by, 0 to 8 (read/write)
			
			#Attribute_MediaBlock_Position			; media block: start, relative to its parent block when it has one (read/write)
			#Attribute_MediaBlock_AbsolutePosition	; media block: start on the timeline itself (read only)
			#Attribute_MediaBlock_Duration			; media block: length in time units (read/write)
			#Attribute_MediaBlock_Color				; media block: the strip along its top (read/write)
			#Attribute_MediaBlock_Icon				; media block: ImageID drawn before the label, 0 for none (read/write)
			#Attribute_MediaBlock_Container			; media block: can hold children, and so gives its line a sub-row (read/write)
			#Attribute_MediaBlock_Selected			; media block: part of the current selection (read/write)
			#Attribute_MediaBlock_Data				; media block: the caller's own pointer (read/write)
			#Attribute_MediaBlock_Parent			; media block: the container it sits in, 0 when it sits straight on a line (read only)
			#Attribute_MediaBlock_ChildCount		; media block: children it holds (read only)
			#Attribute_MediaBlock_Line				; media block: index of the line it sits on, -1 when it is a child (read only)
			#Attribute_MediaBlock_Tracks			; media block: bitmask of the tracks it animates, so 1 << #TimeLine_Track_X (read/write). Adding a key sets its bit, removing the last key on a track clears it.
			#Attribute_MediaBlock_Folded			; media block: its own rows merged into one strip along its bar (read/write)
			#Attribute_MediaBlock_RowCount			; media block: rows of its own, 0 for a block on the six tracks (read only)
			#Attribute_MediaBlock_Depth				; media block: 0 on a line, 1 inside a container, 2 inside that one's... (read only)

			#Attribute_MediaBlockRow_Id				; media block row: the caller's own value (read/write)
			#Attribute_MediaBlockRow_Block			; media block row: the block it belongs to (read only)
			#Attribute_MediaBlockRow_Index			; media block row: its place among the block's rows (read only)
			#Attribute_MediaBlockRow_Color			; media block row: its keys' colour, 0 for the theme's (read/write)
			#Attribute_MediaBlockRow_KeyCount		; media block row: keys on it (read only)

			#Attribute_MediaBlockKey_Time			; media block key or marker: its time, relative to its block; a line marker's is absolute (read/write)
			#Attribute_MediaBlockKey_AbsoluteTime	; media block key or marker: its time on the timeline itself (read only)
			#Attribute_MediaBlockKey_Data			; media block key or marker: the caller's own value (read/write)
			#Attribute_MediaBlockKey_Shape			; media block key: #TimeLine_Key_Linear, _Held or _Curve (read/write)
			#Attribute_MediaBlockKey_Color			; media block key or marker: 0 for the theme's (read/write)
			#Attribute_MediaBlockKey_Selected		; media block key or marker: part of the key selection (read/write)
			#Attribute_MediaBlockKey_Block			; media block key or marker: the block it belongs to, 0 for a line's marker (read only)
			#Attribute_MediaBlockKey_Row			; media block key: the row it sits on, 0 on one of the six tracks or for a marker (read only)
			#Attribute_MediaBlockKey_Track			; media block key: its #TimeLine_Track_*, -1 on a row or for a marker (read only)
			#Attribute_MediaBlockKey_Marker			; media block key: #True for a marker (read only)
			#Attribute_MediaBlockKey_Line			; media block key or marker: index of the line it shows on (read only)
		CompilerEndIf
		
		CompilerIf Defined(EnableSequencer, #PB_Module)
			#Attribute_Sequencer_FrameRate			; Sequencer gadget: what drags snap to, in frames per second; 0 for nothing (read/write)
			#Attribute_Sequencer_Fitted				; Sequencer gadget: the whole duration fits the width, and goes on fitting it until the user zooms (read/write)
			#Attribute_Sequencer_Scale				; Sequencer gadget: the zoom, in points per second; never narrower than the fit (read/write)
			#Attribute_Sequencer_HoverItem			; Sequencer gadget: the row under the pointer, -1 for none (read only)
			#Attribute_Sequencer_CurveMode			; Sequencer gadget: the body draws the curves it is given, in bands, rather than the rows (read/write)
			#Attribute_Sequencer_Looping			; Sequencer gadget: its play range is drawn as looping (read/write)
			#Attribute_Sequencer_Folded				; Sequencer item: its channels hidden (read/write)
			#Attribute_Sequencer_ChannelCount		; Sequencer item: channels it holds (read only)
			#Attribute_Sequencer_HasRange			; Sequencer item: shows the range SetSequencerRange gave it (read/write)
			#Attribute_Sequencer_FlagBars			; Sequencer item: its own flags drawn as bars, each running until the next (read/write)
			
			#Attribute_SequencerMark_Item			; sequencer mark: index of the row it sits on (read only)
			#Attribute_SequencerMark_Channel		; sequencer mark: its channel in that row, -1 for a flag on the row itself (read only)
			#Attribute_SequencerMark_Selected		; sequencer mark: part of the selection (read/write)
			#Attribute_SequencerMark_Data			; sequencer mark: the caller's own value (read/write)
			#Attribute_SequencerMark_Color			; sequencer mark: a bar's or a flag's colour, 0 for the theme's (read/write)
			#Attribute_SequencerMark_Period			; sequencer mark: a bar's cycle in milliseconds, ticked wherever it repeats; 0 for none (read/write)
			#Attribute_SequencerMark_Once			; sequencer mark: the cycle plays once - ticked where it ends, the bar faint after (read/write)
			#Attribute_SequencerMark_Length			; sequencer mark: a span's length in milliseconds - on a FlagBars row, a bar of its own length whose end drags; 0 for none (read/write)
		CompilerEndIf
		
		CompilerIf Defined(EnableAssetGrid, #PB_Module)
			#Attribute_AssetGrid_DragX				; AssetGrid gadget: where the pointer is while a drag goes on, in gadget points - usually outside it (read only)
			#Attribute_AssetGrid_DragY
			#Attribute_AssetGrid_DropX				; AssetGrid gadget: where the last drag was let go, in the same points (read only)
			#Attribute_AssetGrid_DropY
			#Attribute_AssetGrid_HoverItem			; AssetGrid gadget: the tile under the pointer, -1 for none (read only)
		CompilerEndIf
		
		CompilerIf Defined(EnableAssetList, #PB_Module)
			#Attribute_AssetList_DragX				; AssetList gadget: where the pointer is while a drag goes on, in gadget points - usually outside it (read only)
			#Attribute_AssetList_DragY
			#Attribute_AssetList_DropX				; AssetList gadget: where the last drag was let go, in the same points (read only)
			#Attribute_AssetList_DropY
			#Attribute_AssetList_HoverItem			; AssetList gadget: the row under the pointer, -1 for none (read only)
			#Attribute_AssetList_MoveTarget			; AssetList gadget: where the last move goes, an item; -1 for the end of the list (read only)
			#Attribute_AssetList_MovePlace			; AssetList gadget: …#AssetList_Before, #AssetList_Inside (a folder's last item) or #AssetList_After it and its contents (read only)
			#Attribute_AssetList_EditItem			; AssetList gadget (#Editable): the item being renamed, -1 for none; set it to open the editor there (read/write)
			#Attribute_AssetList_Folded				; AssetList item: a folder's contents are hidden (read/write)
			#Attribute_AssetList_Folder				; AssetList item: it is a folder (read only)
			#Attribute_AssetList_Level				; AssetList item: its depth, 0 at the top (read only)
			#Attribute_AssetList_Count				; AssetList item: the items a folder holds, its subfolders' included (read only)
		CompilerEndIf
	EndEnumeration
	
	CompilerIf Defined(EnableTimeline, #PB_Module)
		Enumeration ; TimeLine keyable tracks — a block animates any subset, and each one it uses earns its line a sub-row
			#TimeLine_Track_X
			#TimeLine_Track_Y
			#TimeLine_Track_Width
			#TimeLine_Track_Height
			#TimeLine_Track_Opacity
			#TimeLine_Track_Angle
			
			#__TimeLine_Track_Count
		EndEnumeration
		
		#TimeLine_Track_Content = #__TimeLine_Track_Count	; the children band - it holds blocks rather than keys, but names and folds like a track
		#__TimeLine_Band_Count = #__TimeLine_Track_Count + 1

		Enumeration ; TimeLine key shapes
			#TimeLine_Key_Linear				; a diamond
			#TimeLine_Key_Held					; a square: the value holds until the next key
			#TimeLine_Key_Curve					; a disc: eased, or following a curve
		EndEnumeration
	CompilerEndIf
	
	CompilerIf Defined(EnableSequencer, #PB_Module)
		Enumeration ; What a Sequencer channel draws its marks as
			#Sequencer_Keys							; diamonds
			#Sequencer_Bars							; labelled bars, each running until the next one starts
		EndEnumeration
		#Sequencer_Picked = 2						; SetGadgetItemState: picks a row alongside the current one
	CompilerEndIf
	
	Enumeration ; Corners
		#Corner_All
		#Corner_Top
		#Corner_Bottom
		#Corner_Left
		#Corner_Right
		#Corner_TopLeft
		#Corner_TopRight
		#Corner_BottomLeft
		#Corner_BottomRight
		#Corner_TopLeftBottomRight
		#Corner_TopRightBottomLeft
	EndEnumeration
	
	Enumeration; Colors
		#Color_Text_Cold	= #PB_Gadget_FrontColor
		#Color_Back_Cold	= #PB_Gadget_BackColor
		#Color_Line_Cold	= #PB_Gadget_LineColor
		
		#Color_Back_Warm
		#Color_Back_Hot
		#Color_Back_Disabled
		
		#Color_Text_Warm
		#Color_Text_Hot
		#Color_Text_Disabled
		
		#Color_Parent										; The parent (window or container) color, used for rounded corners and stuff like that
		
		#Color_Shade_Cold
		#Color_Shade_Warm
		#Color_Shade_Hot
		#Color_Shade_Disabled
		
		#Color_Line_Warm
		#Color_Line_Hot
		#Color_Line_Disabled
		
		#Color_Special1_Cold
		#Color_Special1_Warm
		#Color_Special1_Hot
		#Color_Special1_Disabled
		
		#Color_Special2_Cold
		#Color_Special2_Warm
		#Color_Special2_Hot
		#Color_Special2_Disabled
		
		#Color_Special3_Cold
		#Color_Special3_Warm
		#Color_Special3_Hot
		#Color_Special3_Disabled
		
		#Color_WindowBorder
	EndEnumeration
	
	Enumeration; Subclass
		#SubClass_EventHandler
		#SubClass_GadgetCallback
		#SubClass_FreeGadget
		#SubClass_GetGadgetState
		#SubClass_SetGadgetState
		#SubClass_GetGadgetText
		#SubClass_SetGadgetText
		#SubClass_AddGadgetItem2
		#SubClass_AddGadgetItem3
		#SubClass_RemoveGadgetItem
		#SubClass_ClearGadgetItemList
		#SubClass_ResizeGadget
		#SubClass_CountGadgetItems
		#SubClass_GetGadgetItemState
		#SubClass_SetGadgetItemState
		#SubClass_GetGadgetItemText
		#SubClass_SetGadgetItemText
		#SubClass_OpenGadgetList2
		#SubClass_GadgetX
		#SubClass_GadgetY
		#SubClass_GadgetWidth
		#SubClass_GadgetHeight
		#SubClass_HideGadget
		#SubClass_AddGadgetColumn
		#SubClass_RemoveGadgetColumn
		#SubClass_GetGadgetAttribute
		#SubClass_SetGadgetAttribute
		#SubClass_GetGadgetItemAttribute2
		#SubClass_SetGadgetItemAttribute2
		#SubClass_SetGadgetColor
		#SubClass_GetGadgetColor
		#SubClass_SetGadgetItemColor2
		#SubClass_GetGadgetItemColor2
		#SubClass_SetGadgetItemData
		#SubClass_GetGadgetItemData
		#SubClass_GetRequiredSize
		#SubClass_SetActiveGadget
		#SubClass_GetGadgetFont
		#SubClass_SetGadgetFont
		#SubClass_SetGadgetItemImage
		#SubClass_DropHandler
	EndEnumeration
	
	Enumeration ;State
		#Cold
		#Warm
		#Hot
		#Disabled
	EndEnumeration
	
	Enumeration 1 ;Drag private
		#Drag_HListItem
		#Drag_VListItem
		#Drag_LibraryItem
	EndEnumeration
	
	Enumeration ;Ordered Canvas event, starting from 0
		#LeftClick       	
		#RightClick      	
		#LeftDoubleClick 	
		#RightDoubleClick	
		#Focus           	
		#LostFocus       	
		#Resize 		 	
		#MouseEnter      	
		#MouseLeave      	
		#MouseMove       	
		#LeftButtonDown  	
		#LeftButtonUp    	
		#RightButtonDown 	
		#RightButtonUp   	
		#MiddleButtonDown	
		#MiddleButtonUp	
		#MouseWheel      	
		#KeyDown         	
		#KeyUp           	
		#Input           	
		
		#__EVENTSIZE
	EndEnumeration
	
	Enumeration #PB_EventType_FirstCustomValue; EventType
		#EventType_ForcefulChange
		#EventType_ItemRightClick
		#EventType_ItemTextChange
		#EventType_TreeFold
		
		CompilerIf Defined(EnableLayerList, #PB_Module)
			#EventType_LayerVisibility			; LayerList: a row's eye was clicked - GetGadgetState is that row
			#EventType_LayerFold				; LayerList: a group was folded or unfolded - GetGadgetState is that group
			#EventType_LayerLock				; LayerList: a row's padlock was clicked - GetGadgetState is that row
		CompilerEndIf
		
		CompilerIf Defined(EnableParameterList, #PB_Module)
			#EventType_ParameterAdd				; ParameterList: the plus on a group row was clicked - GetGadgetState is that group
			#EventType_ParameterRemove			; ParameterList: the cross on a row was clicked - GetGadgetState is that row
			#EventType_ParameterFold			; ParameterList: a row was folded or unfolded - GetGadgetState is that row
			#EventType_ParameterColumnClick		; ParameterList: a column title was clicked - #Attribute_ParameterList_ClickedColumn is which. Sorting is the host's: the rows carry a tree, and reordering them freely would break it.
		CompilerEndIf
		
		CompilerIf Defined(EnableTimeline, #PB_Module)
			#EventType_TimeLinePlayerMove		; TimeLine: the playhead moved - EventData is its new position
			#EventType_TimeLineBlockSelect		; TimeLine: the block selection changed
			#EventType_TimeLineBlockChange		; TimeLine: the user moved, resized or deleted blocks
			#EventType_TimeLineBlockEdit		; TimeLine: a block was double clicked - EventData is that block
			#EventType_TimeLineFold				; TimeLine: a line was folded or unfolded - EventData is its index
			#EventType_TimeLineKeySelect		; TimeLine: the key selection changed
			#EventType_TimeLineKeyChange		; TimeLine: the user retimed or deleted keys
			#EventType_TimeLineKeyEdit			; TimeLine: a key or marker was double clicked - EventData is that key
			#EventType_TimeLineBlockFold		; TimeLine: a block's own rows were folded or unfolded - EventData is that block
			#EventType_TimeLineLineMove			; TimeLine: the user dragged a line elsewhere - EventData is where it was, GetGadgetState where it is
		CompilerEndIf
		
		CompilerIf Defined(EnableSequencer, #PB_Module)
			#EventType_SequencerPlayhead		; Sequencer: the user moved the playhead - EventData is where, in milliseconds
			#EventType_SequencerSelect			; Sequencer: the user changed the mark selection
			#EventType_SequencerMove			; Sequencer: the user dragged the selected marks to new times
			#EventType_SequencerRange			; Sequencer: the user trimmed a row's range - EventData is that row
			#EventType_SequencerDelete			; Sequencer: Delete was pressed; what goes is the host's call
			#EventType_SequencerFold			; Sequencer: a row was folded or unfolded - EventData is its index
			#EventType_SequencerCurveMove		; Sequencer: the user dragged a key on a curve - GetSequencerCurveDrag says which, and to where
			#EventType_SequencerPlayRange		; Sequencer: the user set the play range on the ruler - GetSequencerPlayRange says where
			#EventType_SequencerMarkLength		; Sequencer: the user dragged a span's end - EventData is the mark, its Length attribute the new length
			#EventType_SequencerRows			; Sequencer: Ctrl+click picked a row alongside the current one, or let it go - GetGadgetItemState says which are
		CompilerEndIf
		
		CompilerIf Defined(EnableAssetGrid, #PB_Module)
			#EventType_AssetGridDrag			; AssetGrid: a tile is being dragged out - EventData is its index
			#EventType_AssetGridDragMove		; AssetGrid: …and the pointer moved, to #Attribute_AssetGrid_DragX/Y
			#EventType_AssetGridDrop			; AssetGrid: …and was let go, where #Attribute_AssetGrid_DropX/Y say
			#EventType_AssetGridCancel			; AssetGrid: …or was called off, by Escape or the right button
			#EventType_AssetGridOpen			; AssetGrid: a tile was double-clicked - EventData is its index
		CompilerEndIf
		
		CompilerIf Defined(EnableAssetList, #PB_Module)
			#EventType_AssetListDrag			; AssetList: an item is being dragged - EventData is its index
			#EventType_AssetListDragMove		; AssetList: …and the pointer moved, to #Attribute_AssetList_DragX/Y
			#EventType_AssetListDrop			; AssetList: …and was let go outside the list, where #Attribute_AssetList_DropX/Y say
			#EventType_AssetListMove			; AssetList: …or inside it, to be moved where #Attribute_AssetList_MoveTarget/MovePlace say: the list itself is unchanged
			#EventType_AssetListCancel			; AssetList: …or was called off, by Escape or the right button
			#EventType_AssetListFold			; AssetList: the user folded or opened a folder - EventData is its index
			#EventType_AssetListOpen			; AssetList: an item was double-clicked or Enter pressed on it - EventData is its index
		CompilerEndIf
		
		#EventType_PropertyBoxArrow		; PropertyBox: an arrow on a row was clicked - GetGadgetState is that row, EventData -1 for the left and 1 for the right
		#EventType_PropertyBoxEditNext	; PropertyBox plumbing: PropertyBoxEditNext posts this to itself
		#EventType_FirstAvailableCustomValue
	EndEnumeration	
	
	Enumeration #PB_Event_FirstCustomValue
		#Event_CloseMenu
		#Event_MenuDeactivated
		#Event_CloseWindowLater		; private: see CloseWindowLater()
		
		#Event_FirstAvailableCustomValue
	EndEnumeration
	
	Enumeration ;Gadget Item State
		#Item_State_Untoggled
		#Item_State_Toggled
		#Item_State_Enabled
		#Item_State_Disabled
	EndEnumeration
	
	Structure Event
		EventType.l
		MouseX.l
		MouseY.l
		Param.l
	EndStructure
	
	Structure Text
		OriginalText.s
		LineCount.b
		LineLimit.b
		Image.i
		ImageX.i
		ImageY.i
		Text.s
		TextX.i
		TextY.i
		VectorAlign.i
		FontID.i
		FontScale.i
		HAlign.b
		VAlign.b
		Width.l
		Height.l
		RequiredWidth.w
		RequiredHeight.w
		Dirty.b				; raised by whoever changes the block's width, font or text; PrepareVectorTextBlock clears it, the row painters measure a dirty block on sight
	EndStructure
	
	Structure VerticalListItem
		Text.Text
		*Data
	EndStructure
	
	Structure Library_Item
		ImageID.i
		ImageX.i
		ImageY.i
		ImageWidth.i
		ImageHeight.i
		HoverState.b
		Selected.b
		*Section.Library_Section
		*Data
		Text.Text
	EndStructure
	
	Structure Library_Section
		Height.l
		Text.Text
		*Data
		List *Items.Library_Item()
	EndStructure
	
	Structure Theme
		BackColor.l[4]
		FrontColor.l[4]
		ShadeColor.l[4]
		TextColor.l[4]
		LineColor.l[4]
		Special1.l[4]
		Special2.l[4]
		Special3.l[4]
		WindowColor.l
		Highlight.l
		CornerRadius.b
		WindowTitle.l
	EndStructure
	;}
	
	;{ Public procedures declaration
	; Utilities
	Declare CurrentWindow()
	
	; Setters
	Declare SetCurrentTheme(*Theme.Theme)
	Declare SetDarkMode(State)								; Enable or disable the dark theme
	Declare SetAccessibilityMode(State)						; Enable or disable accessibility mode. If enabled, gadget falls back on to their default PB version, making them compatible with important features like screen readers or RTL languages.
	Declare SubClassFunction(Gadget, Function, *Address)	; Subclass any gadget function (Works with native pb gadgets too)
	
	; Getters
	Declare GetAccessibilityMode()							; Returns the current accessibility state.
	Declare GetCurrentTheme()								; Returns the current theme address
	Declare.i GadgetParentWindow(Gadget)
	Declare.i GetGadgetTheme(Gadget)
	
	; Window
	Declare Window(Window, X, Y, InnerWidth, InnerHeight, Title.s, Flags = #Default, Parent = #Null)
	Declare OpenWindowGadgetList(Window)
	Declare AddWindowMenu(Window, Menu, Title.s)
	Declare SetWindowBounds(Window, MinWidth, MinHeight, MaxWidth, MaxHeight)
	Declare SetWindowIcon(Window, ImageID)
	Declare WindowSetColor(Window, ColorType, Color)
	Declare GetWindowIcon(Window)
	Declare WindowGetColor(Window, ColorType)
	
	; Menu
	Declare GetWindowContainer(Window)						; The themed window's client container gadget (-1 on the plain fallback)
	Declare.i GetWindowMenuButton(Window, Index)
	
	Declare SetWindowLabel(Window, Text.s)					; Title text, menu-aware; also sets the OS caption
	Declare FlatMenu(Flags = #Default)
	Declare FreeFlatMenu(Menu)											; also removes it from window title bars and submenu entries
	Declare AddFlatMenuItem(Menu, MenuItem, Position, Text.s, ImageID = 0, SubMenu = 0)	; Position: where it goes, -1 for the end
	Declare RemoveFlatMenuItem(Menu, MenuItem)											; MenuItem: the ID given to AddFlatMenuItem, as PB's menu calls
	Declare SetFlatMenuItemText(Menu, MenuItem, Text.s)
	Declare AddFlatMenuSeparator(Menu, Position)
	Declare ShowFlatMenu(FlatMenu, X = -1, Y = -1)
	Declare SetFlatMenuColor(Menu, ColorType, Color)
	Declare DisableFlatMenuItem(Menu, MenuItem, State)
	Declare.i FlatMenuOpenSub(FlatMenu)
	Declare.i FlatMenuHoverItem(FlatMenu)
	
	; Gadgets
	Declare GetGadgetImage(Gadget)
	Declare SetGadgetImage(Gadget, ImageID)
	Declare GetGadgetItemImage(Gadget, Position)
	Declare StringSetSelection(Gadget, Position, Length)
	
	Declare Button(Gadget, x, y, Width, Height, Text.s, Flags = #Default)
	Declare Toggle(Gadget, x, y, Width, Height, Text.s, Flags = #Default)
	Declare CheckBox(Gadget, x, y, Width, Height, Text.s, Flags = #Default)
	Declare ScrollBar(Gadget, x, y, Width, Height, Min, Max, PageLength, Flags = #Default)
	Declare Label(Gadget, x, y, Width, Height, Text.s, Flags = #Default)
	Declare ScrollArea(Gadget, x, y, Width, Height, ScrollAreaWidth, ScrollAreaHeight, ScrollStep = 0, Flags = #Default)	; ScrollStep 0: 3 points
	Declare TrackBar(Gadget, x, y, Width, Height, Minimum, Maximum, Flags = #Default)
	Declare ProgressBar(Gadget, x, y, Width, Height, Minimum, Maximum, Flags = #Default)
	Declare Combo(Gadget, x, y, Width, Height, Flags = #Default)
	Declare VerticalList(Gadget, x, y, Width, Height, Flags = #Default, *CustomItem = #False)
	Declare Container(Gadget, x, y, Width, Height, Flags = #Default)
	Declare Radio(Gadget, x, y, Width, Height, Text.s, RadioGroup.s = "", Flags = #Default)
	Declare Library(Gadget, x, y, Width, Height, Flags = #Default, *CustomItem = #False)
	Declare PropertyBox(Gadget, x, y, Width, Height, Flags = #Default)
	Declare Tree(Gadget, x, y, Width, Height, Flags = #Default)
	Declare HorizontalList(Gadget, x, y, Width, Height, Flags = #Default)
	Declare Tab(Gadget, x, y, Width, Height, Flags = #Default)
	Declare String(Gadget, x, y, Width, Height, Text.s, Flags = #Default)
	Declare ColorPicker(Gadget, x, y, Width, Height, Flags = #Default)
	Declare ToolBar(Gadget, x, y, Width, Height, Flags = #Default)
	Declare ToolBarAddMode(Gadget, Item, Text.s, ImageID = 0)	; Add a mode to a #ToolBar_ModeButton item. Returns the mode index, -1 on failure.
	Declare ToolBarGetMode(Gadget, Item)						; Active mode index of a mode button item (-1 if it has no mode yet)
	Declare ToolBarSetMode(Gadget, Item, Mode)					; Set the active mode of a mode button item (does not post a change event)
	Declare.i PropertyBoxEditNext(Gadget, Backwards = #False)	; Commit the open editor and move it to the next text row. #False if it could not
	Declare.i PropertyBoxEdit(Gadget, Row)						; Open a text row's editor. #False if the row has none
	Declare.i PropertyBoxValuePoint(Gadget, Row, *X.Integer, *Y.Integer)	; Where to click a row's value, in gadget pixels. #False if the row is not on screen
	Declare.i SetPropertyBoxOptionImage(Gadget, Row, Option, ImageID)		; An image beside one option of a Combo row, in its list and in the cell while chosen; 0 for none
	
	; Tooltip
	Declare ShowTooltip(Text.s, X, Y, *ThemeData.Theme)
	Declare HideTooltip()
	Declare.i TooltipWindowID()
	
	; Misc
	Declare PrepareVectorTextBlock(*TextData.Text)
	Declare DrawVectorTextBlock(*TextData.Text, X, Y, Alpha = 255)
	Declare Disable(Gadget, State)
	Declare Freeze(Gadget, State)
	Declare BeginMeasuring()	; One text-measuring session for every item added until EndMeasuring - bracket a bulk AddGadgetItem in it
	Declare EndMeasuring()
	Declare AddPathRoundedBox(X, Y, Width, Height, Radius, Type = #Corner_All)
	Declare LoadSvgIcon(FileName.s, Size, Color)
	Declare CatchSvgIcon(*Buffer, BufferLength, Size, Color)
	Declare DragPreviewVisible(State)						; Show/hide the floating drag preview mid-drag (in-place preview takes over)
	Declare EditGadgetItemText(Gadget)
	Declare ToggleGadgetItemVisibility(Gadget)				; Flip the focused row's eye, as clicking it does
	Declare SimulateGadgetEvent(Gadget, PBEventType, MouseX = 0, MouseY = 0, Param = 0) ; Run a canvas event through the gadget's handler, bypassing the OS input queue
	
	; Drag & drop
	Declare AdvancedDragPrivate(Type, ImageID, OffsetX, OffsetY, Action = #PB_Drag_Copy)
	Declare AdvancedDragFiles(File.s, ImageID, OffsetX, OffsetY, Action = #PB_Drag_Copy)
	Declare AdvancedDragText(Text.s, ImageID, OffsetX, OffsetY, Action = #PB_Drag_Copy)
	Declare AdvancedDragImage(ImageID, OffsetX, OffsetY, Action = #PB_Drag_Copy)
	Declare RegisterDropCallback(*Callback)
	Declare.i AdvancedDragActive()
	
	; The Weird
	Declare.i KeyboardClaimed()
	Declare ForwardKeyToFocus(VirtualKey)
	
	; TimeLine
	CompilerIf Defined(EnableTimeline, #PB_Module)
		Declare TimeLine(Gadget, x, y, Width, Height, Flags = #Default)
		Declare.i AddMediaBlock(Gadget, Line, Position, Duration, Text.s, Color = 0, Icon = 0, *Data = 0, *Parent = 0)	; the new block, 0 on failure
		Declare RemoveMediaBlock(Gadget, *Block)
		Declare MoveMediaBlock(Gadget, *Block, Line, Position, *Parent = 0)
		Declare ResizeMediaBlock(Gadget, *Block, Position, Duration)
		Declare ScaleMediaBlockContents(Gadget, *Block, Position, Duration)	; resize, stretching the keys and subclips inside to match
		Declare.i GetMediaBlockAttribute(Gadget, *Block, Attribute)
		Declare SetMediaBlockAttribute(Gadget, *Block, Attribute, Value)
		Declare.s GetMediaBlockText(Gadget, *Block)
		Declare SetMediaBlockText(Gadget, *Block, Text.s)
		Declare.i CountMediaBlocks(Gadget, Line = -1)				; Line -1 counts every block the gadget holds, children included
		Declare.i GetMediaBlock(Gadget, Line, Index)
		Declare.i GetMediaBlockChild(Gadget, *Block, Index)
		Declare.i SelectedMediaBlock(Gadget, Index = 0)
		Declare.i CountSelectedMediaBlocks(Gadget)
		Declare.i AddMediaBlockKey(Gadget, *Block, Track, Time, Value.d = 0)	; the new key, or the one already at that time
		Declare RemoveMediaBlockKey(Gadget, *Key)
		Declare MoveMediaBlockKey(Gadget, *Key, Time)
		Declare.i FindMediaBlockKey(Gadget, *Block, Track, Time)		; the key at exactly that time, 0 when there is none
		Declare.i CountMediaBlockKeys(Gadget, *Block, Track = -1)		; Track -1 counts every track of the block
		Declare.i GetMediaBlockKey(Gadget, *Block, Track, Index)
		Declare.i GetMediaBlockKeyTime(Gadget, *Key)			; relative to its block, like the block is to its parent
		Declare.d GetMediaBlockKeyValue(Gadget, *Key)
		Declare SetMediaBlockKeyValue(Gadget, *Key, Value.d)
		Declare SetTimeLineTrackName(Gadget, Track, Text.s)		; the label a track shows in the line list; #TimeLine_Track_Content names the children band
		Declare SetMediaBlockKeySelected(Gadget, *Key, State)	; selecting a key drops any block selection, and the other way round
		Declare.i SelectedMediaBlockKey(Gadget, Index = 0)
		Declare.i CountSelectedMediaBlockKeys(Gadget)
		Declare.s GetTimeLineTrackName(Gadget, Track)
		Declare.i AddMediaBlockRow(Gadget, *Block, Text.s, Id = 0, Position = -1)	; one of the block's own attribute rows, Position -1 after the others; the row, 0 on failure or for a block keyed on the six tracks
		Declare RemoveMediaBlockRow(Gadget, *Row)				; its keys go with it
		Declare.i CountMediaBlockRows(Gadget, *Block)			; 0 for a block keyed on the six tracks
		Declare.i GetMediaBlockRow(Gadget, *Block, Index)		; in the order they show
		Declare.i FindMediaBlockRow(Gadget, *Block, Id)			; the first row with that caller id, 0 when there is none
		Declare.s GetMediaBlockRowText(Gadget, *Row)			; the name it shows under
		Declare SetMediaBlockRowText(Gadget, *Row, Text.s)		; its label, in the list and on its band
		Declare.i GetMediaBlockRowAttribute(Gadget, *Row, Attribute)	; #Attribute_MediaBlockRow_*
		Declare SetMediaBlockRowAttribute(Gadget, *Row, Attribute, Value)	; #Attribute_MediaBlockRow_Id or _Color
		Declare.i AddMediaBlockRowKey(Gadget, *Row, Time, Value.d = 0)	; the new key, or the one already at that time revalued
		Declare.i FindMediaBlockRowKey(Gadget, *Row, Time)		; the key at exactly that time, 0 when there is none
		Declare.i GetMediaBlockRowKey(Gadget, *Row, Index)		; in time order
		Declare.i AddTimeLineMarker(Gadget, Line, *Block, Time, Text.s = "", Color = 0)	; a moment with no length, on *Block (Time relative to it) or else on the line; a key handle, 0 on failure
		Declare.i CountTimeLineMarkers(Gadget, Line, *Block = 0)	; the block's markers, or the line's own when *Block is 0
		Declare.i GetTimeLineMarker(Gadget, Line, *Block, Index)	; in time order
		Declare.i GetMediaBlockKeyAttribute(Gadget, *Key, Attribute)	; any key or marker
		Declare SetMediaBlockKeyAttribute(Gadget, *Key, Attribute, Value)	; the read/write #Attribute_MediaBlockKey_*
		Declare.s GetMediaBlockKeyText(Gadget, *Key)			; a marker's label
		Declare SetMediaBlockKeyText(Gadget, *Key, Text.s)		; shown beside a marker's flag
	CompilerEndIf
	
	; Sequencer
	CompilerIf Defined(EnableSequencer, #PB_Module)
		Declare Sequencer(Gadget, x, y, Width, Height, Flags = #Default)
		Declare.i AddSequencerChannel(Gadget, Item, Text.s, Kind = #Sequencer_Keys)		; the channel's index in its row, -1 on failure
		Declare.i AddSequencerMark(Gadget, Item, Channel, Time.d, Text.s = "", *Data = 0)	; Channel -1 flags the row itself; the new mark, 0 on failure
		Declare RemoveSequencerMark(Gadget, *Mark)
		Declare.i CountSequencerMarks(Gadget, Item, Channel)
		Declare.i GetSequencerMark(Gadget, Item, Channel, Index)		; in time order
		Declare.d GetSequencerMarkTime(Gadget, *Mark)
		Declare SetSequencerMarkTime(Gadget, *Mark, Time.d)
		Declare.s GetSequencerMarkText(Gadget, *Mark)
		Declare SetSequencerMarkText(Gadget, *Mark, Text.s)
		Declare.i GetSequencerMarkAttribute(Gadget, *Mark, Attribute)
		Declare SetSequencerMarkAttribute(Gadget, *Mark, Attribute, Value)
		Declare.i SelectedSequencerMark(Gadget, Index = 0)			; the first is the one the user picked last
		Declare.i CountSelectedSequencerMarks(Gadget)
		Declare ClearSequencerSelection(Gadget)
		Declare SetSequencerRange(Gadget, Item, Start.d, Finish.d)
		Declare.i GetSequencerRange(Gadget, Item, *Start.Double, *Finish.Double)	; #False when the row shows none
		Declare SetSequencerPlayRange(Gadget, Start.d, Finish.d)					; what plays between, on the ruler; Finish <= Start for none
		Declare.i GetSequencerPlayRange(Gadget, *Start.Double, *Finish.Double)		; #False when there is none
		Declare SetSequencerDuration(Gadget, Seconds.d)
		Declare.d GetSequencerDuration(Gadget)
		Declare SetSequencerPlayhead(Gadget, Seconds.d)
		Declare.d GetSequencerPlayhead(Gadget)
		Declare ClearSequencerCurves(Gadget, Note.s = "")	; the body says Note until curves come
		Declare.i AddSequencerBand(Gadget, Text.s, Unit.s = "")	; a strip of the body with its own value axis: its index, -1 on failure
		Declare.i AddSequencerCurve(Gadget, Band, Text.s, Color, From.d, Interval.d, Count, *Samples)	; Text names it in its band's legend; Count doubles at *Samples, Interval seconds apart: its index, -1 on failure
		Declare AddSequencerCurvePoint(Gadget, Curve, Time.d, Value.d, *Data)							; a key on the curve, which picks the mark with the same *Data
		Declare.i GetSequencerCurveDrag(Gadget, *Time.Double, *Value.Double, *Curve.Integer)			; the *Data of the key the last drag let go, and where
	CompilerEndIf
	
	; AssetGrid
	CompilerIf Defined(EnableAssetGrid, #PB_Module)
		Declare AssetGrid(Gadget, x, y, Width, Height, Flags = #Default)
	CompilerEndIf
	
	; AssetList
	CompilerIf Defined(EnableAssetList, #PB_Module)
		#AssetList_LevelMask = $FF		; AddGadgetItem flags: the item's depth (0 at the top), the items after it at a greater depth being a folder's contents...
		#AssetList_Folder = $100		; ...and this one for a folder
		#AssetList_Fixed = $200			; ...and this one for an item that can't be dragged or renamed
		Enumeration
			#AssetList_Before
			#AssetList_Inside
			#AssetList_After
		EndEnumeration
		Declare AssetList(Gadget, x, y, Width, Height, Flags = #Default)
		Declare AssetListItemAt(Gadget, x, y)	; the item shown at that point of the gadget, -1 for none: where a file dropped on it goes
	CompilerEndIf
	
	; LayerList
	CompilerIf Defined(EnableLayerList, #PB_Module)
		Declare LayerList(Gadget, x, y, Width, Height, Flags = #Default, *CustomItem = #False)
		Declare.i LayerListReveal(Gadget, Item)	; scroll one item into view; #False if it is folded away
		Declare.i LayerListScrollOffset(Gadget)	; …and how far it is scrolled now, in pixels
	CompilerEndIf
	
	; ParameterList
	CompilerIf Defined(EnableParameterList, #PB_Module)
		Enumeration ; What a ParameterList row is - set with #Attribute_ParameterList_Kind
			#ParameterList_Value				; a name, an expression, and the reading it comes to
			#ParameterList_Group				; a band across the table: foldable, and may carry a plus
			#ParameterList_Branch				; a foldable name with no expression of its own
		EndEnumeration
		
		Enumeration ; What a ParameterList COLUMN shows - set with #Attribute_ParameterList_ColumnRole
			#ParameterList_Cell					; a plain cell, typed into when the row's #Attribute_ParameterList_Editable bit for it is set
			#ParameterList_Tree					; the indented name; the first such column carries the chevron and the plus
			#ParameterList_Derived				; a reading rather than something typed: greyed, never editable, and recoloured by #Attribute_ParameterList_Faulty
		EndEnumeration
		
		; A gadget is born with three columns - Name, Expression and Value - which AddGadgetColumn adds to and RemoveGadgetColumn thins out.
		
		Enumeration
			#ParameterList_PointCell
			#ParameterList_PointButton			; the cross only answers on the hovered row
			#ParameterList_PointFold
		EndEnumeration
		
		Declare ParameterList(Gadget, x, y, Width, Height, Flags = #Default)
		Declare.i ParameterListEdit(Gadget, Row, Column)	; open a cell's editor from the host
		Declare.i ParameterListPoint(Gadget, Row, What, Column, *X.Integer, *Y.Integer)	; #False if the row is not on screen
	CompilerEndIf
	
	CompilerIf #PB_Compiler_OS <> #PB_OS_Windows
		Declare _Linux_PropMapSize()
	CompilerEndIf
	
	; Debug builds only: Debug-print every UITK allocation still alive and return the count.
	; Call it after closing everything to catch library-side leaks.
	CompilerIf #PB_Compiler_Debugger
		Declare DumpAllocations()
	CompilerEndIf
	;}
EndDeclareModule

Module UITK
	EnableExplicit
	
	CompilerIf #PB_Compiler_Debugger
		
		Structure SAllocation
			Size.i
			File.s
			Line.i
			Pointer.i
		EndStructure
		
		Global NewList Memories.SAllocation()
		
		Macro AllocateStructureX(Variable, StructureName)
			AddElement(Memories())
			Memories()\Size = SizeOf(StructureName)
			Memories()\File = #PB_Compiler_File
			Memories()\Line = #PB_Compiler_Line
			Memories()\Pointer = AllocateStructure(StructureName)
			Variable = Memories()\Pointer
		EndMacro
		
		Macro FreeStructureX(Memory)
			ForEach Memories()
				If Memories()\Pointer = Memory
					DeleteElement(Memories())
					Break
				EndIf
			Next
			FreeStructure(Memory)
		EndMacro
		
		Procedure DumpAllocations()
			ForEach Memories()
				Debug "UITK leak: " + Str(Memories()\Size) + " bytes, allocated at " + GetFilePart(Memories()\File) + ":" + Str(Memories()\Line)
			Next
			ProcedureReturn ListSize(Memories())
		EndProcedure
	CompilerElse
		Macro AllocateStructureX(Variable, StructureName)
			Variable = AllocateStructure(StructureName)
		EndMacro
		
		Macro FreeStructureX(Memory)
			FreeStructure(Memory)
		EndMacro
	CompilerEndIf
	
	;{ Cross-platform stubs — make the Win32-heavy parts of the module compile on Linux.
	CompilerIf #PB_Compiler_OS <> #PB_OS_Windows
		; the theme a UITK::Window hands to the gadgets created in it (GetProp_ "UITK_WindowData")
		Structure ThemedWindow
			Theme.Theme
		EndStructure
		; Per-widget key/value storage. On Windows the Win32 GetProp_/SetProp_ store on
		; the HWND itself; elsewhere we back it with a process-wide PB Map keyed on
		; "<widget>:<name>". A destroy hook (GTK signal, Cocoa associated object) walks the map and removes
		; the matching entries when the widget goes away, so accumulated state doesn't
		; leak for the lifetime of the process. UITK_CleanupRegistered tracks which
		; widgets we've already wired the destroy hook on so we only do it once each.
		Global NewMap UITK_PropMap.i()
		Global NewMap UITK_CleanupRegistered.b()
		; Marks UITK_PropMap entries whose value is an allocation we own and must
		; FreeStructure when the owning widget is destroyed. Most SetProp_ callers
		; just store opaque pointers (PB cleans up the targets via the gadget vtable);
		; only a handful of places allocate cross-widget state — UITK::Window's
		; per-window ThemedWindow being the canonical example.
		Global NewMap UITK_PropOwned.b()
		
		ProcedureC UITK_PropCleanup_Handler(*widget, *user_data)
			Protected prefix.s = Hex(*widget) + ":"
			Protected prefixLen = Len(prefix)
			Protected key.s, ptr.i
			; Collect keys first; deleting while iterating ForEach a Map is unsafe in PB.
			NewList toDrop.s()
			ForEach UITK_PropMap()
				key = MapKey(UITK_PropMap())
				If Left(key, prefixLen) = prefix
					; FreeStructure any value we own before removing the map entry.
					If FindMapElement(UITK_PropOwned(), key)
						ptr = UITK_PropMap()
						If ptr : FreeStructureX(ptr) : EndIf
						DeleteMapElement(UITK_PropOwned())
					EndIf
					AddElement(toDrop()) : toDrop() = key
				EndIf
			Next
			ForEach toDrop()
				DeleteMapElement(UITK_PropMap(), toDrop())
			Next
			DeleteMapElement(UITK_CleanupRegistered(), Hex(*widget))
		EndProcedure
		
		CompilerIf #PB_Compiler_OS = #PB_OS_Linux
			ImportC ""
				; Minimal GTK surface — signal connection for our destroy hook and the
				; two GdkPixbuf accessors used by UITK_GetImageSize. PB already links
				; libgtk-3 / libgdk-3 / libgobject-2 / libgdk_pixbuf-2.0 transitively,
				; so we don't need to name a .so.
				g_signal_connect_data(instance.i, detailed_signal.p-ascii, c_handler.i, user_data.i, destroy_data.i, connect_flags.l)
				gdk_pixbuf_get_width(pixbuf.i)
				gdk_pixbuf_get_height(pixbuf.i)
				gtk_widget_get_visible(widget.i)
				gtk_widget_in_destruction(widget.i)
				gtk_widget_get_toplevel(widget.i)
				gtk_widget_is_toplevel(widget.i)
				gtk_window_move(window.i, x.l, y.l)
				gtk_window_resize(window.i, width.l, height.l)
			EndImport
			
			Procedure UITK_EnsureCleanupHook(hWnd)
				; Connect "destroy" once per widget; subsequent SetProp_ calls on the same
				; widget find it in the registry and skip the (idempotent but wasteful) work.
				If hWnd And Not FindMapElement(UITK_CleanupRegistered(), Hex(hWnd))
					UITK_CleanupRegistered(Hex(hWnd)) = #True
					g_signal_connect_data(hWnd, "destroy", @UITK_PropCleanup_Handler(), 0, 0, 0)
				EndIf
			EndProcedure
			
			Procedure IsWindowVisible_(hWnd)
				ProcedureReturn Bool(hWnd And gtk_widget_get_visible(hWnd))
			EndProcedure
		CompilerElse
			Declare UITK_EnsureCleanupHook(hWnd)
			
			Procedure IsWindowVisible_(hWnd)
				ProcedureReturn Bool(hWnd And CocoaMessage(0, hWnd, "isVisible"))
			EndProcedure
		CompilerEndIf
		
		Procedure GetProp_(hWnd, name.s)
			Protected key.s = Hex(hWnd) + ":" + name
			If FindMapElement(UITK_PropMap(), key)
				ProcedureReturn UITK_PropMap()
			EndIf
			ProcedureReturn 0
		EndProcedure
		
		Procedure SetProp_(hWnd, name.s, value)
			UITK_PropMap(Hex(hWnd) + ":" + name) = value
			UITK_EnsureCleanupHook(hWnd)
			ProcedureReturn 1
		EndProcedure
		
		; SetOwnedProp_: same as SetProp_ but also marks the value as a UITK
		; AllocateStructureX-allocated pointer. When the widget's destroy signal
		; fires, UITK_PropCleanup_Handler will FreeStructure the pointer before
		; dropping the map entry — fixing what would otherwise be a per-widget leak.
		Procedure SetOwnedProp_(hWnd, name.s, *ptr)
			Protected key.s = Hex(hWnd) + ":" + name
			UITK_PropMap(key)  = *ptr
			UITK_PropOwned(key) = #True
			UITK_EnsureCleanupHook(hWnd)
			ProcedureReturn 1
		EndProcedure
		
		Procedure RemoveProp_(hWnd, name.s)
			Protected key.s = Hex(hWnd) + ":" + name
			Protected old = 0
			If FindMapElement(UITK_PropMap(), key)
				old = UITK_PropMap()
				DeleteMapElement(UITK_PropMap())
			EndIf
			ProcedureReturn old
		EndProcedure
		
		Procedure _Linux_PropMapSize()
			; Internal: verification hook for the Phase-3 cleanup test. Reports the
			; current size of UITK_PropMap so tests can assert it drops to zero after
			; the GTK destroy signal fires. Not part of the public API.
			ProcedureReturn MapSize(UITK_PropMap())
		EndProcedure
		Procedure SetWindowLongPtr_(hWnd, idx, val) : ProcedureReturn 0 : EndProcedure
		Procedure GetWindowLongPtr_(hWnd, idx)      : ProcedureReturn 0 : EndProcedure
		Procedure CallWindowProc_(*proc, hWnd, msg, wp, lp) : ProcedureReturn 0 : EndProcedure
		Procedure SendMessage_(hWnd, msg, wp, lp)   : ProcedureReturn 0 : EndProcedure
		Procedure IsZoomed_(hWnd)                   : ProcedureReturn 0 : EndProcedure
		#SWP_NOSIZE        = $1
		#SWP_NOMOVE        = $2
		#SWP_NOZORDER      = $4
		#SWP_NOREDRAW      = $8
		#SWP_FRAMECHANGED  = $20
		CompilerIf #PB_Compiler_OS = #PB_OS_MacOS
			Procedure SetWindowPos_(hWnd, after, x, y, w, h, flags)	; windows only (popups, reorder ghost): x/y are top-left screen coordinates, w/h the outer size
				Protected Frame.NSRect, Screen.NSRect
				If hWnd = 0
					ProcedureReturn 0
				EndIf
				CocoaMessage(@Frame, hWnd, "frame")
				CocoaMessage(@Screen, CocoaMessage(0, CocoaMessage(0, 0, "NSScreen screens"), "objectAtIndex:", 0), "frame")
				If Not flags & #SWP_NOSIZE
					Frame\origin\y + Frame\size\height - h		; Cocoa frames grow from the bottom: keep the top edge where it was
					Frame\size\width = w
					Frame\size\height = h
				EndIf
				If Not flags & #SWP_NOMOVE
					Frame\origin\x = x
					Frame\origin\y = Screen\size\height - y - Frame\size\height
				EndIf
				CocoaMessage(0, hWnd, "setFrame:@", @Frame, "display:", Bool(Not flags & #SWP_NOREDRAW))
				ProcedureReturn 1
			EndProcedure
		CompilerElse
			Procedure SetWindowPos_(hWnd, after, x, y, w, h, flags)	; windows only (popups, reorder ghost): GTK places them in logical units, PB's own
				If hWnd = 0 Or gtk_widget_is_toplevel(hWnd) = 0
					ProcedureReturn 0
				EndIf
				If Not flags & #SWP_NOSIZE
					gtk_window_resize(hWnd, w, h)
				EndIf
				If Not flags & #SWP_NOMOVE
					gtk_window_move(hWnd, x, y)
				EndIf
				ProcedureReturn 1
			EndProcedure
		CompilerEndIf
		Procedure SetClassLongPtr_(hWnd, idx, val)  : ProcedureReturn 0 : EndProcedure
		Procedure MonitorFromWindow_(hWnd, flag)    : ProcedureReturn 0 : EndProcedure
		Procedure GetMonitorInfo_(hMon, *mi)        : ProcedureReturn 0 : EndProcedure
		Procedure GetModuleHandle_(name.s)          : ProcedureReturn 0 : EndProcedure
		Procedure SetBkMode_(hdc, mode)             : ProcedureReturn 0 : EndProcedure
		Procedure CreatePatternBrush_(hbm)          : ProcedureReturn 0 : EndProcedure
		Procedure DeleteObject_(h)                  : ProcedureReturn 0 : EndProcedure
		Procedure SetWindowsHookEx_(t, *fn, h, tid) : ProcedureReturn 0 : EndProcedure
		Procedure UnhookWindowsHookEx_(h)           : ProcedureReturn 0 : EndProcedure
		Procedure CallNextHookEx_(h, code, wp, lp)  : ProcedureReturn 0 : EndProcedure
		CompilerIf #PB_Compiler_OS = #PB_OS_MacOS
			Procedure SetLayeredWindowAttributes_(hWnd, key, alpha, flags)	; the reorder ghosts' translucency: a whole-window alpha (the colour key is never used)
				Protected Value.d = alpha / 255.0
				CocoaMessage(0, hWnd, "setAlphaValue:@", @Value)
				ProcedureReturn 1
			EndProcedure
		CompilerElse
			Procedure SetLayeredWindowAttributes_(hWnd, key, alpha, flags) : ProcedureReturn 0 : EndProcedure
		CompilerEndIf
		Procedure GetObject_(h, size, *out)         : ProcedureReturn 0 : EndProcedure
		; Win32 constants used across the module — all zero off Windows (the call sites no-op anyway).
		#GWL_WNDPROC       = 0
		#GWL_EXSTYLE       = 0
		#GCL_HBRBACKGROUND = 0
		#WS_EX_LAYERED     = 0
		#WS_OVERLAPPEDWINDOW = 0
		#WS_SYSMENU        = 0
		#LWA_ALPHA         = 0
		#WM_NCHITTEST      = 0
		#WM_NCCALCSIZE     = 0
		#WM_NCACTIVATE     = 0
		#WM_NCDESTROY      = 0
		#WM_CTLCOLORSTATIC = 0
		#WM_CTLCOLORBTN    = 0
		#WM_GETMINMAXINFO  = 0
		#WM_SIZE           = 0
		#WH_MOUSE_LL       = 0
		#NUL               = 0
		#MONITOR_DEFAULTTONEAREST = 0
		; BITMAP stub so existing per-gadget code that declares `HBitmap.BITMAP` still compiles.
		Structure BITMAP
			bmType.l
			bmWidth.l
			bmHeight.l
			bmWidthBytes.l
			bmPlanes.w
			bmBitsPixel.w
			bmBits.i
		EndStructure
	CompilerEndIf
	;}
	
	;{ Macro
	Macro InitializeObject(GadgetType)
		*GadgetData\Gadget = Gadget
		*GadgetData\this = IsGadget(Gadget)
		*GadgetData\ParentWindow = CurrentWindow()
		
		*GadgetData\Width = Width
		*GadgetData\Height = Height
		
		*GadgetData\Border = Bool(Flags & #Border)
		
		*GadgetData\Redraw = @GadgetType#_Redraw()
		
		*GadgetData\DropHover = -1
		
		If Flags & #HAlignCenter
			*GadgetData\TextBlock\HAlign = #HAlignCenter
		ElseIf Flags & #HAlignRight
			*GadgetData\TextBlock\HAlign = #HAlignRight
		Else
			*GadgetData\TextBlock\HAlign = #HAlignLeft
		EndIf
		
		If Flags & #VAlignCenter
			*GadgetData\TextBlock\VAlign = #VAlignCenter
		ElseIf Flags & #VAlignBottom
			*GadgetData\TextBlock\VAlign = #VAlignBottom
		Else
			*GadgetData\TextBlock\VAlign = #VAlignTop
		EndIf
		
		*GadgetData\EventHandler = @GadgetType#_EventHandler()
		*GadgetData\VT\FreeGadget = @Default_FreeGadget()
		*GadgetData\VT\ResizeGadget = @Default_ResizeGadget()
		
		; Getters
		*GadgetData\VT\GetGadgetFont = @Default_GetFont()
		*GadgetData\VT\GetGadgetColor = @Default_GetColor()
		*GadgetData\VT\GetGadgetState = @Default_GetState()
		*GadgetData\VT\GetRequiredSize = @Default_GetRequiredSize()
		*GadgetData\VT\GetGadgetText = @Default_GetText()
		*GadgetData\VT\GetGadgetAttribute = @Default_GetAttribute()
		
		; Setters
		*GadgetData\VT\SetGadgetFont = @Default_SetFont()
		*GadgetData\VT\SetGadgetColor = @Default_SetColor()
		*GadgetData\VT\SetGadgetState = @Default_SetState()
		*GadgetData\VT\SetGadgetText = @Default_SetText()
		*GadgetData\VT\SetGadgetAttribute = @Default_SetAttribute()
		
		*GadgetData\DefaultEventHandler = @Default_EventHandle()
		
		*GadgetData\TextBlock\LineLimit = -1
		*GadgetData\TextBlock\FontID = DefaultFont
		
		*GadgetData\Enabled = #True
		
		If Gadget = -1 Or Flags & #Gadget_Meta
			*GadgetData\MetaGadget = #True
			*GadgetData\OriginX = X
			*GadgetData\OriginY = Y
		Else
			BindGadgetEvent(Gadget, *GadgetData\DefaultEventHandler)
		EndIf
	EndMacro
	
	Macro RedrawObject()
		If *GadgetData\Redraw And Not *GadgetData\Freeze And *GadgetData\Width > 0 And *GadgetData\Height > 0
			If *GadgetData\MetaGadget
				
			Else
				StartCanvasVectorDrawing(*GadgetData\Gadget)
				AddPathBox(*GadgetData\OriginX, *GadgetData\OriginY, *GadgetData\Width, *GadgetData\Height, #PB_Path_Default)
				ClipPath(#PB_Path_Preserve)
				VectorSourceColor(*GadgetData\ThemeData\WindowColor)
				FillPath()
				MeasuringDepth + 1
				*GadgetData\Redraw(*GadgetData)
				MeasuringDepth - 1
				StopVectorDrawing()
			EndIf
		EndIf
	EndMacro
	
	Declare InheritParentColor(Gadget, *ThemeData.Theme)
	
	Macro CreateGadgetObject(GadgetDataType)
		If Gadget = #PB_Any
			Gadget = Result
		EndIf
		
		*this = IsGadget(Gadget)
		AllocateStructureX(*GadgetData, GadgetDataType)
		CopyMemory(*this\vt, *GadgetData\vt, SizeOf(GadgetVT))
		*GadgetData\OriginalVT = *this\VT
		*this\VT = *GadgetData
		
		AllocateStructureX(*ThemeData, Theme)
		
		If Flags & #DarkMode
			*GadgetData\BaseTheme = @DarkTheme
		ElseIf Flags & #LightMode
			*GadgetData\BaseTheme = @LightTheme
		Else
			Protected *WindowData.ThemedWindow = GetProp_(WindowID(CurrentWindow()), "UITK_WindowData")
			If *WindowData
				*GadgetData\BaseTheme = @*WindowData\Theme
			Else
				*GadgetData\BaseTheme = *DefaultTheme
			EndIf
		EndIf
		CopyStructure(*GadgetData\BaseTheme, *ThemeData, Theme)
		InheritParentColor(Gadget, *ThemeData)
		
		AddMapElement(GadgetHandler(), Str(GadgetID(Gadget)))
		GadgetHandler() = Gadget
	EndMacro
	
	CompilerIf #PB_Compiler_OS = #PB_OS_Linux
		Global NewList ClosePending()
		
		Procedure ClosePendingWindows()
			ForEach ClosePending()
				If IsWindow(ClosePending())
					CloseWindow(ClosePending())
				EndIf
			Next
			ClearList(ClosePending())
		EndProcedure
		BindEvent(#Event_CloseWindowLater, @ClosePendingWindows())
		
		Procedure CloseWindowLater(Window)		; a free procedure's popup: at End it runs inside PB's walk of the window list, which closing a window corrupts
			HideWindow(Window, #True)
			AddElement(ClosePending())
			ClosePending() = Window
			PostEvent(#Event_CloseWindowLater)
		EndProcedure
	CompilerElse
		Macro CloseWindowLater(Window)
			CloseWindow(Window)
		EndMacro
	CompilerEndIf
	
	CompilerIf #PB_Compiler_OS = #PB_OS_Linux		; PB's GTK gadget vtable hands text over as UTF-8
		Macro PeekGadgetText(Text)
			PeekS(Text, -1, #PB_UTF8)
		EndMacro
	CompilerElse
		Macro PeekGadgetText(Text)
			PeekS(Text)
		EndMacro
	CompilerEndIf
	
	Macro SetAlpha(Color, Alpha)
		(((Alpha) << 24) + (Color))		; each argument on its own: << outranks + and *, so an unbracketed sum would be shredded
	EndMacro
	
	#OpaqueWhite = $FEFFFFFF	; $FFFFFFFF is #PB_Default as the vtable hands it over: a stored white must never be passed on as it
	
	Procedure OpaqueColor(Color)	; a plain RGB is stored opaque
		If Alpha(Color) = 0
			Color = SetAlpha(Color, 255)
		EndIf
		If (Color & $FFFFFFFF) = $FFFFFFFF
			Color = #OpaqueWhite
		EndIf
		ProcedureReturn Color
	EndProcedure
	
	Macro Floor(Number)
		Round(Number, #PB_Round_Down)
	EndMacro
	
	Macro Ceil(Number)
		Round(Number, #PB_Round_Up)
	EndMacro
	
	Macro BorderMargin
		7 * \Border
	EndMacro
	
	;}
	
	;{ Private variables, structures and constants
	CompilerSelect #PB_Compiler_OS
		CompilerCase #PB_OS_Windows ;{
			Prototype GetAttribute(*This, Attribute.l)
			Prototype SetAttribute(*This, Attribute.l, Value)
			Structure GadgetVT
				GadgetType.l
				SizeOf.l
				*GadgetCallback
				*FreeGadget
				*GetGadgetState
				*SetGadgetState
				*GetGadgetText
				*SetGadgetText
				*AddGadgetItem2
				*AddGadgetItem3
				*RemoveGadgetItem
				*ClearGadgetItemList
				*ResizeGadget
				*CountGadgetItems
				*GetGadgetItemState
				*SetGadgetItemState
				*GetGadgetItemText
				*SetGadgetItemText
				*OpenGadgetList2
				*GadgetX
				*GadgetY
				*GadgetWidth
				*GadgetHeight
				*HideGadget
				*AddGadgetColumn
				*RemoveGadgetColumn
				*GetGadgetAttribute.GetAttribute
				*SetGadgetAttribute.SetAttribute
				*GetGadgetItemAttribute2
				*SetGadgetItemAttribute2
				*SetGadgetColor
				*GetGadgetColor
				*SetGadgetItemColor2
				*GetGadgetItemColor2
				*SetGadgetItemData
				*GetGadgetItemData
				*GetRequiredSize
				*SetActiveGadget
				*GetGadgetFont
				*SetGadgetFont
				*SetGadgetItemImage
				
				; From here on, custom procedures
				*GetGadgetItemImage
				*DropHandler
			EndStructure
			
			Structure PB_Gadget
				*Gadget
				*vt.GadgetVT
				UserData.i
				OldCallback.i
				Daten.i[4]
			EndStructure
			;}
		CompilerCase #PB_OS_Linux   ;{
			Prototype GetAttribute(*This, Attribute.l)
			Prototype SetAttribute(*This, Attribute.l, Value)
			; Mirrors PB 6.40's PB_GadgetVT (sdk/c/PureLibraries/Gadget/Gadget.h).
			; Field order MUST match; PB dispatches by offset, not by name.
			; UITK extensions go strictly AFTER PB's last field.
			Structure GadgetVT
				SizeOf.l
				GadgetType.l
				*ActivateGadget
				*FreeGadget
				*GetGadgetState
				*SetGadgetState
				*GetGadgetText
				*SetGadgetText
				*AddGadgetItem2
				*AddGadgetItem3
				*RemoveGadgetItem
				*ClearGadgetItemList    ; PB header calls this ClearGadgetItems; name diverges from PB but offset is correct
				*ResizeGadget
				*CountGadgetItems
				*GetGadgetItemState
				*SetGadgetItemState
				*GetGadgetItemText
				*SetGadgetItemText
				*SetGadgetFont
				*OpenGadgetList2
				*AddGadgetColumn
				*GetGadgetAttribute.GetAttribute
				*SetGadgetAttribute.SetAttribute
				*GetGadgetItemAttribute2
				*SetGadgetItemAttribute2
				*RemoveGadgetColumn
				*SetGadgetColor
				*GetGadgetColor
				*SetGadgetItemColor2
				*GetGadgetItemColor2
				*SetGadgetItemData
				*GetGadgetItemData
				*GetGadgetFont
				*SetGadgetItemImage
				; ---- UITK private extensions, never dispatched by PB ----
				; HideGadget is NOT in PB's Linux vtable (PB calls gtk_widget_hide directly).
				; The other three are needed by InitializeObject() and SubClassFunction shared code.
				*HideGadget
				*GetRequiredSize
				*GetGadgetItemImage
				*DropHandler
			EndStructure
			
			; Mirrors PB 6.40's PB_GadgetStructure. Adding RootWindowID and the full Data[6]
			; so any future cast through *this\UserData or *this\Daten reads the right bytes.
			Structure PB_Gadget
				*Gadget
				*GadgetContainer
				*vt.GadgetVT
				RootWindowID.i
				UserData.i
				Daten.i[6]
			EndStructure ;}
		CompilerCase #PB_OS_MacOS   ;{
			Prototype GetAttribute(*This, Attribute.l)
			Prototype SetAttribute(*This, Attribute.l, Value)
			Structure GadgetVT				; Cocoa PB has no vtable: this is UITK's own table, laid out as Windows' so #SubClass_* keeps working
				GadgetType.l
				SizeOf.l
				*GadgetCallback
				*FreeGadget
				*GetGadgetState
				*SetGadgetState
				*GetGadgetText
				*SetGadgetText
				*AddGadgetItem2
				*AddGadgetItem3
				*RemoveGadgetItem
				*ClearGadgetItemList
				*ResizeGadget
				*CountGadgetItems
				*GetGadgetItemState
				*SetGadgetItemState
				*GetGadgetItemText
				*SetGadgetItemText
				*OpenGadgetList2
				*GadgetX
				*GadgetY
				*GadgetWidth
				*GadgetHeight
				*HideGadget
				*AddGadgetColumn
				*RemoveGadgetColumn
				*GetGadgetAttribute.GetAttribute
				*SetGadgetAttribute.SetAttribute
				*GetGadgetItemAttribute2
				*SetGadgetItemAttribute2
				*SetGadgetColor
				*GetGadgetColor
				*SetGadgetItemColor2
				*GetGadgetItemColor2
				*SetGadgetItemData
				*GetGadgetItemData
				*GetRequiredSize
				*SetActiveGadget
				*GetGadgetFont
				*SetGadgetFont
				*SetGadgetItemImage
				
				*GetGadgetItemImage
				*DropHandler
			EndStructure
			
			Structure PB_GadgetCocoa		; PB's own record, sdk/c/PureLibraries/Gadget/Gadget.h
				*Gadget
				*Container
				*Functions
				UserData.i
				WindowID.i
				Type.l
				Flags.l
			EndStructure
			
			Structure PB_Gadget				; UITK's shadow of a gadget: PB's record has no spare field to hold vt, so IsGadget() hands this out instead
				*vt.GadgetVT
				*Real.PB_GadgetCocoa
				*Functions					; PB's PBGadgetFunctions object, class-swapped to a UITK_ subclass
				Gadget.i
			EndStructure
			;}
	CompilerEndSelect
	
	CompilerIf #PB_Compiler_OS = #PB_OS_MacOS ;{ Cocoa bridge: PB messages a gadget's PBGadgetFunctions object, whose UITK_ subclass hands each message to the shadow's vt
		ImportC ""
			objc_getClass(Name.p-ascii)
			objc_allocateClassPair(*Super, Name.p-ascii, Extra)
			objc_registerClassPair(*Class)
			object_getClass(*Object)
			object_setClass(*Object, *Class)
			class_getName(*Class)
			class_getSuperclass(*Class)
			class_addMethod(*Class, *Selector, *Imp, *Types)
			class_getInstanceMethod(*Class, *Selector)
			class_getMethodImplementation(*Class, *Selector)
			method_getTypeEncoding(*Method)
			sel_registerName(Name.p-ascii)
			class_getInstanceVariable(*Class, Name.p-ascii)
			ivar_getOffset(*Ivar)
			objc_setAssociatedObject(*Object, *Key, *Value, Policy)
		EndImport
		
		PrototypeC   Cocoa_V(*Self, *Sel)
		PrototypeC.q Cocoa_Q(*Self, *Sel)
		PrototypeC.i Cocoa_I(*Self, *Sel)
		PrototypeC   Cocoa_V_L(*Self, *Sel, A.l)
		PrototypeC   Cocoa_V_Q(*Self, *Sel, A.q)
		PrototypeC   Cocoa_V_I(*Self, *Sel, A.i)
		PrototypeC.q Cocoa_Q_L(*Self, *Sel, A.l)
		PrototypeC.i Cocoa_I_L(*Self, *Sel, A.l)
		PrototypeC   Cocoa_V_LQ(*Self, *Sel, A.l, B.q)
		PrototypeC   Cocoa_V_LI(*Self, *Sel, A.l, B.i)
		PrototypeC   Cocoa_V_LLLL(*Self, *Sel, A.l, B.l, C.l, D.l)
		PrototypeC.q Cocoa_Q_LIIL(*Self, *Sel, A.l, B.i, C.i, D.l)
		PrototypeC   Cocoa_V_LIL(*Self, *Sel, A.l, B.i, C.l)
		PrototypeC.i Cocoa_I_LL(*Self, *Sel, A.l, B.l)
		PrototypeC   Cocoa_V_LLQL(*Self, *Sel, A.l, B.l, C.q, D.l)
		PrototypeC.q Cocoa_Q_LLL(*Self, *Sel, A.l, B.l, C.l)
		PrototypeC   Cocoa_V_LLIL(*Self, *Sel, A.l, B.l, C.i, D.l)
		PrototypeC.i Cocoa_I_LLL(*Self, *Sel, A.l, B.l, C.l)
		PrototypeC.i Cocoa_ColorRGBA(*Class, *Sel, R.d, G.d, B.d, A.d)
		
		Prototype   Slot_0(*this)
		Prototype.s Slot_0s(*this)
		Prototype   Slot_1(*this, A)
		Prototype   Slot_s(*this, Text.s)
		Prototype   Slot_2(*this, A, B)
		Prototype.s Slot_2s(*this, A, B)
		Prototype   Slot_3(*this, A, B, C)
		Prototype   Slot_4(*this, A, B, C, D)
		Prototype   Slot_1s1(*this, A, Text.s, B)
		Prototype   Slot_1s2(*this, A, Text.s, B, C)
		
		Structure Cocoa_Method
			*Sel
			*Imp
		EndStructure
		
		Global NewMap Cocoa_Shadow.i()			; address of a gadget's PBGadgetFunctions object -> its *PB_Gadget shadow (the GadgetID ivar is -1 for every #PB_Any gadget)
		Global NewList Cocoa_Method.Cocoa_Method()
		Global NativeVT.GadgetVT					; every gadget's OriginalVT: each slot calls PB's own implementation
		
		Global *Cocoa_MsgSend = dlsym_(-2, "objc_msgSend")
		
		Macro Cocoa_Super(Self, Selector)
			class_getMethodImplementation(class_getSuperclass(object_getClass(Self)), Selector)
		EndMacro
		
		Procedure.s Cocoa_String(*NSString)
			If *NSString
				ProcedureReturn PeekS(CocoaMessage(0, *NSString, "UTF8String"), -1, #PB_UTF8)
			EndIf
		EndProcedure
		
		Procedure Cocoa_NSString(Text.s)
			ProcedureReturn CocoaMessage(0, 0, "NSString stringWithString:$", @Text)
		EndProcedure
		
		Procedure Cocoa_ColorToRGB(*Color)		; PB hands over a Device RGB NSColor and has already dropped any alpha
			Protected R.d, G.d, B.d, A.d
			If *Color
				If CocoaMessage(0, CocoaMessage(0, *Color, "colorSpace"), "colorSpaceModel") <> 1
					*Color = CocoaMessage(0, *Color, "colorUsingColorSpace:", CocoaMessage(0, 0, "NSColorSpace deviceRGBColorSpace"))
				EndIf
				If *Color
					CocoaMessage(0, *Color, "getRed:", @R, "green:", @G, "blue:", @B, "alpha:", @A)
				EndIf
			EndIf
			ProcedureReturn RGB(Round(R * 255, #PB_Round_Nearest), Round(G * 255, #PB_Round_Nearest), Round(B * 255, #PB_Round_Nearest))
		EndProcedure
		
		Procedure Cocoa_RGBToColor(Color)
			Protected Make.Cocoa_ColorRGBA = *Cocoa_MsgSend
			ProcedureReturn Make(objc_getClass("NSColor"), sel_registerName("colorWithDeviceRed:green:blue:alpha:"), Red(Color) / 255.0, Green(Color) / 255.0, Blue(Color) / 255.0, 1.0)
		EndProcedure
		
		Procedure Cocoa_Lookup(*Self)
			Protected *Shadow.PB_Gadget
			If FindMapElement(Cocoa_Shadow(), Str(*Self))
				ProcedureReturn Cocoa_Shadow()
			EndIf
		EndProcedure
		
		Global Sel_FreeGadget = sel_registerName("FreeGadget")
		Global Sel_CreateImage = sel_registerName("createImage:height:")
		Global Sel_SetActiveGadget = sel_registerName("ActivateGadget")
		Global Sel_ClearGadgetItemList = sel_registerName("ClearGadgetItems")
		Global Sel_CountGadgetItems = sel_registerName("CountGadgetItems")
		Global Sel_GetGadgetState = sel_registerName("GetGadgetState")
		Global Sel_GetGadgetText = sel_registerName("GetGadgetText")
		Global Sel_GetGadgetFont = sel_registerName("GetGadgetFont")
		Global Sel_RemoveGadgetItem = sel_registerName("RemoveGadgetItem:")
		Global Sel_RemoveGadgetColumn = sel_registerName("RemoveGadgetColumn:")
		Global Sel_HideGadget = sel_registerName("HideGadget:")
		Global Sel_OpenGadgetList2 = sel_registerName("OpenGadgetList:")
		Global Sel_SetGadgetState = sel_registerName("SetGadgetState:")
		Global Sel_SetGadgetText = sel_registerName("SetGadgetText:")
		Global Sel_SetGadgetFont = sel_registerName("SetGadgetFont:")
		Global Sel_GetGadgetAttribute = sel_registerName("GetGadgetAttribute:")
		Global Sel_GetGadgetItemState = sel_registerName("GetGadgetItemState:")
		Global Sel_GetGadgetItemData = sel_registerName("GetGadgetItemData:")
		Global Sel_GetGadgetColor = sel_registerName("GetGadgetColor:")
		Global Sel_SetGadgetAttribute = sel_registerName("SetGadgetAttribute:value:")
		Global Sel_SetGadgetItemState = sel_registerName("SetGadgetItemState:state:")
		Global Sel_SetGadgetItemData = sel_registerName("SetGadgetItemData:value:")
		Global Sel_SetGadgetColor = sel_registerName("SetGadgetColor:color:")
		Global Sel_SetGadgetItemImage = sel_registerName("SetGadgetItemImage:image:")
		Global Sel_ResizeGadget = sel_registerName("ResizeGadget:y:width:height:")
		Global Sel_AddGadgetColumn = sel_registerName("AddGadgetColumn:title:width:")
		Global Sel_SetGadgetItemText = sel_registerName("SetGadgetItemText:text:column:")
		Global Sel_GetGadgetItemText = sel_registerName("GetGadgetItemText:column:")
		Global Sel_SetGadgetItemAttribute2 = sel_registerName("SetGadgetItemAttribute:attribute:value:column:")
		Global Sel_GetGadgetItemAttribute2 = sel_registerName("GetGadgetItemAttribute:attribute:column:")
		Global Sel_SetGadgetItemColor2 = sel_registerName("SetGadgetItemColor:type:color:column:")
		Global Sel_GetGadgetItemColor2 = sel_registerName("GetGadgetItemColor:type:column:")
		Global Sel_AddGadgetItem = sel_registerName("AddGadgetItem:text:image:flags:")	; one message for both PB slots, AddGadgetItem2 and AddGadgetItem3
		
		ProcedureC Imp_FreeGadget(*Self, *Sel)
			Protected *this.PB_Gadget = Cocoa_Lookup(*Self), Call.Slot_0, Super.Cocoa_V
			If *this And *this\vt\FreeGadget
				Call = *this\vt\FreeGadget
				Call(*this) : ProcedureReturn
			EndIf
			Super = Cocoa_Super(*Self, *Sel)
			ProcedureReturn Super(*Self, *Sel)
		EndProcedure
		Procedure Native_FreeGadget(*this.PB_Gadget)
			Protected Super.Cocoa_V = Cocoa_Super(*this\Functions, Sel_FreeGadget)
			Super(*this\Functions, Sel_FreeGadget)
		EndProcedure
		Procedure Cocoa_ClickRefocus(*View)		; is this the canvas focusing itself at the end of its own mouseDown, after the click's handler gave the keyboard to another window (a popup it opened)?
			Protected *Event = CocoaMessage(0, CocoaMessage(0, 0, "NSApplication sharedApplication"), "currentEvent"), *Window, *Content, *Hit, Point.NSPoint
			
			If *Event = 0 Or *View = 0
				ProcedureReturn #False
			EndIf
			Select CocoaMessage(0, *Event, "type")
				Case 1, 3, 25		; NSEventTypeLeftMouseDown, RightMouseDown, OtherMouseDown
				Default
					ProcedureReturn #False
			EndSelect
			
			*Window = CocoaMessage(0, *View, "window")
			If *Window = 0 Or CocoaMessage(0, *Event, "window") <> *Window Or CocoaMessage(0, *Window, "isKeyWindow")
				ProcedureReturn #False
			EndIf
			
			*Content = CocoaMessage(0, *Window, "contentView")
			CocoaMessage(@Point, *Event, "locationInWindow")
			CocoaMessage(@Point, CocoaMessage(0, *Content, "superview"), "convertPoint:@", @Point, "fromView:", 0)
			*Hit = CocoaMessage(0, *Content, "hitTest:@", @Point)
			ProcedureReturn Bool(*Hit And CocoaMessage(0, *Hit, "isDescendantOf:", *View))
		EndProcedure
		
		ProcedureC Imp_SetActiveGadget(*Self, *Sel)
			Protected *this.PB_Gadget = Cocoa_Lookup(*Self), Call.Slot_0, Super.Cocoa_V
			If *this And Cocoa_ClickRefocus(*this\Real\Gadget)	; Cocoa raises LeftButtonDown before the canvas takes focus, Windows after: that handler's popup must keep the keyboard
				ProcedureReturn
			EndIf
			If *this And *this\vt\SetActiveGadget
				Call = *this\vt\SetActiveGadget
				Call(*this) : ProcedureReturn
			EndIf
			Super = Cocoa_Super(*Self, *Sel)
			ProcedureReturn Super(*Self, *Sel)
		EndProcedure
		Procedure Native_SetActiveGadget(*this.PB_Gadget)
			Protected Super.Cocoa_V = Cocoa_Super(*this\Functions, Sel_SetActiveGadget)
			Super(*this\Functions, Sel_SetActiveGadget)
		EndProcedure
		ProcedureC Imp_ClearGadgetItemList(*Self, *Sel)
			Protected *this.PB_Gadget = Cocoa_Lookup(*Self), Call.Slot_0, Super.Cocoa_V
			If *this And *this\vt\ClearGadgetItemList
				Call = *this\vt\ClearGadgetItemList
				Call(*this) : ProcedureReturn
			EndIf
			Super = Cocoa_Super(*Self, *Sel)
			ProcedureReturn Super(*Self, *Sel)
		EndProcedure
		Procedure Native_ClearGadgetItemList(*this.PB_Gadget)
			Protected Super.Cocoa_V = Cocoa_Super(*this\Functions, Sel_ClearGadgetItemList)
			Super(*this\Functions, Sel_ClearGadgetItemList)
		EndProcedure
		ProcedureC.q Imp_CountGadgetItems(*Self, *Sel)
			Protected *this.PB_Gadget = Cocoa_Lookup(*Self), Call.Slot_0, Super.Cocoa_Q
			If *this And *this\vt\CountGadgetItems
				Call = *this\vt\CountGadgetItems
				ProcedureReturn Call(*this)
			EndIf
			Super = Cocoa_Super(*Self, *Sel)
			ProcedureReturn Super(*Self, *Sel)
		EndProcedure
		Procedure Native_CountGadgetItems(*this.PB_Gadget)
			Protected Super.Cocoa_Q = Cocoa_Super(*this\Functions, Sel_CountGadgetItems)
			ProcedureReturn Super(*this\Functions, Sel_CountGadgetItems)
		EndProcedure
		ProcedureC.q Imp_GetGadgetState(*Self, *Sel)
			Protected *this.PB_Gadget = Cocoa_Lookup(*Self), Call.Slot_0, Super.Cocoa_Q
			If *this And *this\vt\GetGadgetState
				Call = *this\vt\GetGadgetState
				ProcedureReturn Call(*this)
			EndIf
			Super = Cocoa_Super(*Self, *Sel)
			ProcedureReturn Super(*Self, *Sel)
		EndProcedure
		Procedure Native_GetGadgetState(*this.PB_Gadget)
			Protected Super.Cocoa_Q = Cocoa_Super(*this\Functions, Sel_GetGadgetState)
			ProcedureReturn Super(*this\Functions, Sel_GetGadgetState)
		EndProcedure
		ProcedureC.i Imp_GetGadgetText(*Self, *Sel)
			Protected *this.PB_Gadget = Cocoa_Lookup(*Self), Call.Slot_0s, Super.Cocoa_I
			If *this And *this\vt\GetGadgetText
				Call = *this\vt\GetGadgetText
				ProcedureReturn Cocoa_NSString(Call(*this))
			EndIf
			Super = Cocoa_Super(*Self, *Sel)
			ProcedureReturn Super(*Self, *Sel)
		EndProcedure
		Procedure.s Native_GetGadgetText(*this.PB_Gadget)
			Protected Super.Cocoa_I = Cocoa_Super(*this\Functions, Sel_GetGadgetText)
			ProcedureReturn Cocoa_String(Super(*this\Functions, Sel_GetGadgetText))
		EndProcedure
		ProcedureC.i Imp_GetGadgetFont(*Self, *Sel)
			Protected *this.PB_Gadget = Cocoa_Lookup(*Self), Call.Slot_0, Super.Cocoa_I
			If *this And *this\vt\GetGadgetFont
				Call = *this\vt\GetGadgetFont
				ProcedureReturn Call(*this)
			EndIf
			Super = Cocoa_Super(*Self, *Sel)
			ProcedureReturn Super(*Self, *Sel)
		EndProcedure
		Procedure Native_GetGadgetFont(*this.PB_Gadget)
			Protected Super.Cocoa_I = Cocoa_Super(*this\Functions, Sel_GetGadgetFont)
			ProcedureReturn Super(*this\Functions, Sel_GetGadgetFont)
		EndProcedure
		ProcedureC Imp_RemoveGadgetItem(*Self, *Sel, Position.l)
			Protected *this.PB_Gadget = Cocoa_Lookup(*Self), Call.Slot_1, Super.Cocoa_V_L
			If *this And *this\vt\RemoveGadgetItem
				Call = *this\vt\RemoveGadgetItem
				Call(*this, Position) : ProcedureReturn
			EndIf
			Super = Cocoa_Super(*Self, *Sel)
			ProcedureReturn Super(*Self, *Sel, Position)
		EndProcedure
		Procedure Native_RemoveGadgetItem(*this.PB_Gadget, Position.l)
			Protected Super.Cocoa_V_L = Cocoa_Super(*this\Functions, Sel_RemoveGadgetItem)
			Super(*this\Functions, Sel_RemoveGadgetItem, Position)
		EndProcedure
		ProcedureC Imp_RemoveGadgetColumn(*Self, *Sel, Position.l)
			Protected *this.PB_Gadget = Cocoa_Lookup(*Self), Call.Slot_1, Super.Cocoa_V_L
			If *this And *this\vt\RemoveGadgetColumn
				Call = *this\vt\RemoveGadgetColumn
				Call(*this, Position) : ProcedureReturn
			EndIf
			Super = Cocoa_Super(*Self, *Sel)
			ProcedureReturn Super(*Self, *Sel, Position)
		EndProcedure
		Procedure Native_RemoveGadgetColumn(*this.PB_Gadget, Position.l)
			Protected Super.Cocoa_V_L = Cocoa_Super(*this\Functions, Sel_RemoveGadgetColumn)
			Super(*this\Functions, Sel_RemoveGadgetColumn, Position)
		EndProcedure
		ProcedureC Imp_HideGadget(*Self, *Sel, State.l)
			Protected *this.PB_Gadget = Cocoa_Lookup(*Self), Call.Slot_1, Super.Cocoa_V_L
			If *this And *this\vt\HideGadget
				Call = *this\vt\HideGadget
				Call(*this, State) : ProcedureReturn
			EndIf
			Super = Cocoa_Super(*Self, *Sel)
			ProcedureReturn Super(*Self, *Sel, State)
		EndProcedure
		Procedure Native_HideGadget(*this.PB_Gadget, State.l)
			Protected Super.Cocoa_V_L = Cocoa_Super(*this\Functions, Sel_HideGadget)
			Super(*this\Functions, Sel_HideGadget, State)
		EndProcedure
		ProcedureC Imp_OpenGadgetList2(*Self, *Sel, Item.l)
			Protected *this.PB_Gadget = Cocoa_Lookup(*Self), Call.Slot_1, Super.Cocoa_V_L
			If *this And *this\vt\OpenGadgetList2
				Call = *this\vt\OpenGadgetList2
				Call(*this, Item) : ProcedureReturn
			EndIf
			Super = Cocoa_Super(*Self, *Sel)
			ProcedureReturn Super(*Self, *Sel, Item)
		EndProcedure
		Procedure Native_OpenGadgetList2(*this.PB_Gadget, Item.l)
			Protected Super.Cocoa_V_L = Cocoa_Super(*this\Functions, Sel_OpenGadgetList2)
			Super(*this\Functions, Sel_OpenGadgetList2, Item)
		EndProcedure
		ProcedureC Imp_SetGadgetState(*Self, *Sel, State.q)
			Protected *this.PB_Gadget = Cocoa_Lookup(*Self), Call.Slot_1, Super.Cocoa_V_Q
			If *this And *this\vt\SetGadgetState
				Call = *this\vt\SetGadgetState
				Call(*this, State) : ProcedureReturn
			EndIf
			Super = Cocoa_Super(*Self, *Sel)
			ProcedureReturn Super(*Self, *Sel, State)
		EndProcedure
		Procedure Native_SetGadgetState(*this.PB_Gadget, State.q)
			Protected Super.Cocoa_V_Q = Cocoa_Super(*this\Functions, Sel_SetGadgetState)
			Super(*this\Functions, Sel_SetGadgetState, State)
		EndProcedure
		ProcedureC Imp_SetGadgetText(*Self, *Sel, *Text)
			Protected *this.PB_Gadget = Cocoa_Lookup(*Self), Call.Slot_s, Super.Cocoa_V_I
			If *this And *this\vt\SetGadgetText
				Call = *this\vt\SetGadgetText
				Call(*this, Cocoa_String(*Text)) : ProcedureReturn
			EndIf
			Super = Cocoa_Super(*Self, *Sel)
			ProcedureReturn Super(*Self, *Sel, *Text)
		EndProcedure
		Procedure Native_SetGadgetText(*this.PB_Gadget, Text.s)
			Protected Super.Cocoa_V_I = Cocoa_Super(*this\Functions, Sel_SetGadgetText)
			Super(*this\Functions, Sel_SetGadgetText, Cocoa_NSString(Text))
		EndProcedure
		ProcedureC Imp_SetGadgetFont(*Self, *Sel, *Font)
			Protected *this.PB_Gadget = Cocoa_Lookup(*Self), Call.Slot_1, Super.Cocoa_V_I
			If *this And *this\vt\SetGadgetFont
				Call = *this\vt\SetGadgetFont
				Call(*this, *Font) : ProcedureReturn
			EndIf
			Super = Cocoa_Super(*Self, *Sel)
			ProcedureReturn Super(*Self, *Sel, *Font)
		EndProcedure
		Procedure Native_SetGadgetFont(*this.PB_Gadget, *Font)
			Protected Super.Cocoa_V_I = Cocoa_Super(*this\Functions, Sel_SetGadgetFont)
			Super(*this\Functions, Sel_SetGadgetFont, *Font)
		EndProcedure
		ProcedureC.q Imp_GetGadgetAttribute(*Self, *Sel, Attribute.l)
			Protected *this.PB_Gadget = Cocoa_Lookup(*Self), Call.Slot_1, Super.Cocoa_Q_L
			If *this And *this\vt\GetGadgetAttribute
				Call = *this\vt\GetGadgetAttribute
				ProcedureReturn Call(*this, Attribute)
			EndIf
			Super = Cocoa_Super(*Self, *Sel)
			ProcedureReturn Super(*Self, *Sel, Attribute)
		EndProcedure
		Procedure Native_GetGadgetAttribute(*this.PB_Gadget, Attribute.l)
			Protected Super.Cocoa_Q_L = Cocoa_Super(*this\Functions, Sel_GetGadgetAttribute)
			ProcedureReturn Super(*this\Functions, Sel_GetGadgetAttribute, Attribute)
		EndProcedure
		ProcedureC.q Imp_GetGadgetItemState(*Self, *Sel, Position.l)
			Protected *this.PB_Gadget = Cocoa_Lookup(*Self), Call.Slot_1, Super.Cocoa_Q_L
			If *this And *this\vt\GetGadgetItemState
				Call = *this\vt\GetGadgetItemState
				ProcedureReturn Call(*this, Position)
			EndIf
			Super = Cocoa_Super(*Self, *Sel)
			ProcedureReturn Super(*Self, *Sel, Position)
		EndProcedure
		Procedure Native_GetGadgetItemState(*this.PB_Gadget, Position.l)
			Protected Super.Cocoa_Q_L = Cocoa_Super(*this\Functions, Sel_GetGadgetItemState)
			ProcedureReturn Super(*this\Functions, Sel_GetGadgetItemState, Position)
		EndProcedure
		ProcedureC.q Imp_GetGadgetItemData(*Self, *Sel, Position.l)
			Protected *this.PB_Gadget = Cocoa_Lookup(*Self), Call.Slot_1, Super.Cocoa_Q_L
			If *this And *this\vt\GetGadgetItemData
				Call = *this\vt\GetGadgetItemData
				ProcedureReturn Call(*this, Position)
			EndIf
			Super = Cocoa_Super(*Self, *Sel)
			ProcedureReturn Super(*Self, *Sel, Position)
		EndProcedure
		Procedure Native_GetGadgetItemData(*this.PB_Gadget, Position.l)
			Protected Super.Cocoa_Q_L = Cocoa_Super(*this\Functions, Sel_GetGadgetItemData)
			ProcedureReturn Super(*this\Functions, Sel_GetGadgetItemData, Position)
		EndProcedure
		ProcedureC.i Imp_GetGadgetColor(*Self, *Sel, ColorType.l)
			Protected *this.PB_Gadget = Cocoa_Lookup(*Self), Call.Slot_1, Super.Cocoa_I_L
			If *this And *this\vt\GetGadgetColor
				Call = *this\vt\GetGadgetColor
				ProcedureReturn Cocoa_RGBToColor(Call(*this, ColorType))
			EndIf
			Super = Cocoa_Super(*Self, *Sel)
			ProcedureReturn Super(*Self, *Sel, ColorType)
		EndProcedure
		Procedure Native_GetGadgetColor(*this.PB_Gadget, ColorType.l)
			Protected Super.Cocoa_I_L = Cocoa_Super(*this\Functions, Sel_GetGadgetColor)
			ProcedureReturn Cocoa_ColorToRGB(Super(*this\Functions, Sel_GetGadgetColor, ColorType))
		EndProcedure
		ProcedureC Imp_SetGadgetAttribute(*Self, *Sel, Attribute.l, Value.q)
			Protected *this.PB_Gadget = Cocoa_Lookup(*Self), Call.Slot_2, Super.Cocoa_V_LQ
			If *this And *this\vt\SetGadgetAttribute
				Call = *this\vt\SetGadgetAttribute
				Call(*this, Attribute, Value) : ProcedureReturn
			EndIf
			Super = Cocoa_Super(*Self, *Sel)
			ProcedureReturn Super(*Self, *Sel, Attribute, Value)
		EndProcedure
		Procedure Native_SetGadgetAttribute(*this.PB_Gadget, Attribute.l, Value)
			Protected Super.Cocoa_V_LQ = Cocoa_Super(*this\Functions, Sel_SetGadgetAttribute)
			Super(*this\Functions, Sel_SetGadgetAttribute, Attribute, Value)
		EndProcedure
		ProcedureC Imp_SetGadgetItemState(*Self, *Sel, Position.l, State.q)
			Protected *this.PB_Gadget = Cocoa_Lookup(*Self), Call.Slot_2, Super.Cocoa_V_LQ
			If *this And *this\vt\SetGadgetItemState
				Call = *this\vt\SetGadgetItemState
				Call(*this, Position, State) : ProcedureReturn
			EndIf
			Super = Cocoa_Super(*Self, *Sel)
			ProcedureReturn Super(*Self, *Sel, Position, State)
		EndProcedure
		Procedure Native_SetGadgetItemState(*this.PB_Gadget, Position.l, State)
			Protected Super.Cocoa_V_LQ = Cocoa_Super(*this\Functions, Sel_SetGadgetItemState)
			Super(*this\Functions, Sel_SetGadgetItemState, Position, State)
		EndProcedure
		ProcedureC Imp_SetGadgetItemData(*Self, *Sel, Position.l, Value.q)
			Protected *this.PB_Gadget = Cocoa_Lookup(*Self), Call.Slot_2, Super.Cocoa_V_LQ
			If *this And *this\vt\SetGadgetItemData
				Call = *this\vt\SetGadgetItemData
				Call(*this, Position, Value) : ProcedureReturn
			EndIf
			Super = Cocoa_Super(*Self, *Sel)
			ProcedureReturn Super(*Self, *Sel, Position, Value)
		EndProcedure
		Procedure Native_SetGadgetItemData(*this.PB_Gadget, Position.l, Value)
			Protected Super.Cocoa_V_LQ = Cocoa_Super(*this\Functions, Sel_SetGadgetItemData)
			Super(*this\Functions, Sel_SetGadgetItemData, Position, Value)
		EndProcedure
		ProcedureC Imp_SetGadgetColor(*Self, *Sel, ColorType.l, *Color)
			Protected *this.PB_Gadget = Cocoa_Lookup(*Self), Call.Slot_2, Super.Cocoa_V_LI
			If *this And *this\vt\SetGadgetColor
				Call = *this\vt\SetGadgetColor
				Call(*this, ColorType, Cocoa_ColorToRGB(*Color)) : ProcedureReturn
			EndIf
			Super = Cocoa_Super(*Self, *Sel)
			ProcedureReturn Super(*Self, *Sel, ColorType, *Color)
		EndProcedure
		Procedure Native_SetGadgetColor(*this.PB_Gadget, ColorType.l, Color)
			Protected Super.Cocoa_V_LI = Cocoa_Super(*this\Functions, Sel_SetGadgetColor)
			Super(*this\Functions, Sel_SetGadgetColor, ColorType, Cocoa_RGBToColor(Color))
		EndProcedure
		ProcedureC Imp_SetGadgetItemImage(*Self, *Sel, Position.l, *Image)
			Protected *this.PB_Gadget = Cocoa_Lookup(*Self), Call.Slot_2, Super.Cocoa_V_LI
			If *this And *this\vt\SetGadgetItemImage
				Call = *this\vt\SetGadgetItemImage
				Call(*this, Position, *Image) : ProcedureReturn
			EndIf
			Super = Cocoa_Super(*Self, *Sel)
			ProcedureReturn Super(*Self, *Sel, Position, *Image)
		EndProcedure
		Procedure Native_SetGadgetItemImage(*this.PB_Gadget, Position.l, *Image)
			Protected Super.Cocoa_V_LI = Cocoa_Super(*this\Functions, Sel_SetGadgetItemImage)
			Super(*this\Functions, Sel_SetGadgetItemImage, Position, *Image)
		EndProcedure
		ProcedureC Imp_ResizeGadget(*Self, *Sel, X.l, Y.l, Width.l, Height.l)
			Protected *this.PB_Gadget = Cocoa_Lookup(*Self), Call.Slot_4, Super.Cocoa_V_LLLL
			If *this And *this\vt\ResizeGadget
				Call = *this\vt\ResizeGadget
				Call(*this, X, Y, Width, Height) : ProcedureReturn
			EndIf
			Super = Cocoa_Super(*Self, *Sel)
			ProcedureReturn Super(*Self, *Sel, X, Y, Width, Height)
		EndProcedure
		Procedure Native_ResizeGadget(*this.PB_Gadget, X.l, Y.l, Width.l, Height.l)
			Protected Super.Cocoa_V_LLLL = Cocoa_Super(*this\Functions, Sel_ResizeGadget)
			Super(*this\Functions, Sel_ResizeGadget, X, Y, Width, Height)
		EndProcedure
		ProcedureC Imp_AddGadgetColumn(*Self, *Sel, Position.l, *Title, Width.l)
			Protected *this.PB_Gadget = Cocoa_Lookup(*Self), Call.Slot_1s1, Super.Cocoa_V_LIL
			If *this And *this\vt\AddGadgetColumn
				Call = *this\vt\AddGadgetColumn
				Call(*this, Position, Cocoa_String(*Title), Width) : ProcedureReturn
			EndIf
			Super = Cocoa_Super(*Self, *Sel)
			ProcedureReturn Super(*Self, *Sel, Position, *Title, Width)
		EndProcedure
		Procedure Native_AddGadgetColumn(*this.PB_Gadget, Position.l, Title.s, Width.l)
			Protected Super.Cocoa_V_LIL = Cocoa_Super(*this\Functions, Sel_AddGadgetColumn)
			Super(*this\Functions, Sel_AddGadgetColumn, Position, Cocoa_NSString(Title), Width)
		EndProcedure
		ProcedureC Imp_SetGadgetItemText(*Self, *Sel, Position.l, *Text, Column.l)
			Protected *this.PB_Gadget = Cocoa_Lookup(*Self), Call.Slot_1s1, Super.Cocoa_V_LIL
			If *this And *this\vt\SetGadgetItemText
				Call = *this\vt\SetGadgetItemText
				Call(*this, Position, Cocoa_String(*Text), Column) : ProcedureReturn
			EndIf
			Super = Cocoa_Super(*Self, *Sel)
			ProcedureReturn Super(*Self, *Sel, Position, *Text, Column)
		EndProcedure
		Procedure Native_SetGadgetItemText(*this.PB_Gadget, Position.l, Text.s, Column.l)
			Protected Super.Cocoa_V_LIL = Cocoa_Super(*this\Functions, Sel_SetGadgetItemText)
			Super(*this\Functions, Sel_SetGadgetItemText, Position, Cocoa_NSString(Text), Column)
		EndProcedure
		ProcedureC.i Imp_GetGadgetItemText(*Self, *Sel, Position.l, Column.l)
			Protected *this.PB_Gadget = Cocoa_Lookup(*Self), Call.Slot_2s, Super.Cocoa_I_LL
			If *this And *this\vt\GetGadgetItemText
				Call = *this\vt\GetGadgetItemText
				ProcedureReturn Cocoa_NSString(Call(*this, Position, Column))
			EndIf
			Super = Cocoa_Super(*Self, *Sel)
			ProcedureReturn Super(*Self, *Sel, Position, Column)
		EndProcedure
		Procedure.s Native_GetGadgetItemText(*this.PB_Gadget, Position.l, Column.l)
			Protected Super.Cocoa_I_LL = Cocoa_Super(*this\Functions, Sel_GetGadgetItemText)
			ProcedureReturn Cocoa_String(Super(*this\Functions, Sel_GetGadgetItemText, Position, Column))
		EndProcedure
		ProcedureC Imp_SetGadgetItemAttribute2(*Self, *Sel, Position.l, Attribute.l, Value.q, Column.l)
			Protected *this.PB_Gadget = Cocoa_Lookup(*Self), Call.Slot_4, Super.Cocoa_V_LLQL
			If *this And *this\vt\SetGadgetItemAttribute2
				Call = *this\vt\SetGadgetItemAttribute2
				Call(*this, Position, Attribute, Value, Column) : ProcedureReturn
			EndIf
			Super = Cocoa_Super(*Self, *Sel)
			ProcedureReturn Super(*Self, *Sel, Position, Attribute, Value, Column)
		EndProcedure
		Procedure Native_SetGadgetItemAttribute2(*this.PB_Gadget, Position.l, Attribute.l, Value, Column.l)
			Protected Super.Cocoa_V_LLQL = Cocoa_Super(*this\Functions, Sel_SetGadgetItemAttribute2)
			Super(*this\Functions, Sel_SetGadgetItemAttribute2, Position, Attribute, Value, Column)
		EndProcedure
		ProcedureC.q Imp_GetGadgetItemAttribute2(*Self, *Sel, Position.l, Attribute.l, Column.l)
			Protected *this.PB_Gadget = Cocoa_Lookup(*Self), Call.Slot_3, Super.Cocoa_Q_LLL
			If *this And *this\vt\GetGadgetItemAttribute2
				Call = *this\vt\GetGadgetItemAttribute2
				ProcedureReturn Call(*this, Position, Attribute, Column)
			EndIf
			Super = Cocoa_Super(*Self, *Sel)
			ProcedureReturn Super(*Self, *Sel, Position, Attribute, Column)
		EndProcedure
		Procedure Native_GetGadgetItemAttribute2(*this.PB_Gadget, Position.l, Attribute.l, Column.l)
			Protected Super.Cocoa_Q_LLL = Cocoa_Super(*this\Functions, Sel_GetGadgetItemAttribute2)
			ProcedureReturn Super(*this\Functions, Sel_GetGadgetItemAttribute2, Position, Attribute, Column)
		EndProcedure
		ProcedureC Imp_SetGadgetItemColor2(*Self, *Sel, Position.l, ColorType.l, *Color, Column.l)
			Protected *this.PB_Gadget = Cocoa_Lookup(*Self), Call.Slot_4, Super.Cocoa_V_LLIL
			If *this And *this\vt\SetGadgetItemColor2
				Call = *this\vt\SetGadgetItemColor2
				Call(*this, Position, ColorType, Cocoa_ColorToRGB(*Color), Column) : ProcedureReturn
			EndIf
			Super = Cocoa_Super(*Self, *Sel)
			ProcedureReturn Super(*Self, *Sel, Position, ColorType, *Color, Column)
		EndProcedure
		Procedure Native_SetGadgetItemColor2(*this.PB_Gadget, Position.l, ColorType.l, Color, Column.l)
			Protected Super.Cocoa_V_LLIL = Cocoa_Super(*this\Functions, Sel_SetGadgetItemColor2)
			Super(*this\Functions, Sel_SetGadgetItemColor2, Position, ColorType, Cocoa_RGBToColor(Color), Column)
		EndProcedure
		ProcedureC.i Imp_GetGadgetItemColor2(*Self, *Sel, Position.l, ColorType.l, Column.l)
			Protected *this.PB_Gadget = Cocoa_Lookup(*Self), Call.Slot_3, Super.Cocoa_I_LLL
			If *this And *this\vt\GetGadgetItemColor2
				Call = *this\vt\GetGadgetItemColor2
				ProcedureReturn Cocoa_RGBToColor(Call(*this, Position, ColorType, Column))
			EndIf
			Super = Cocoa_Super(*Self, *Sel)
			ProcedureReturn Super(*Self, *Sel, Position, ColorType, Column)
		EndProcedure
		Procedure Native_GetGadgetItemColor2(*this.PB_Gadget, Position.l, ColorType.l, Column.l)
			Protected Super.Cocoa_I_LLL = Cocoa_Super(*this\Functions, Sel_GetGadgetItemColor2)
			ProcedureReturn Cocoa_ColorToRGB(Super(*this\Functions, Sel_GetGadgetItemColor2, Position, ColorType, Column))
		EndProcedure
		
		ProcedureC.q Imp_AddGadgetItem(*Self, *Sel, Position.l, *Text, *Image, Flags.l)
			Protected *this.PB_Gadget = Cocoa_Lookup(*Self), Call2.Slot_1s1, Call3.Slot_1s2, Super.Cocoa_Q_LIIL
			If *this And *this\vt\AddGadgetItem3 And *this\vt\AddGadgetItem3 <> NativeVT\AddGadgetItem3	; a gadget may install only AddGadgetItem2: the native AddGadgetItem3 it inherited must not shadow it
				Call3 = *this\vt\AddGadgetItem3
				ProcedureReturn Call3(*this, Position, Cocoa_String(*Text), *Image, Flags)
			ElseIf *this And *this\vt\AddGadgetItem2
				Call2 = *this\vt\AddGadgetItem2
				ProcedureReturn Call2(*this, Position, Cocoa_String(*Text), *Image)
			EndIf
			Super = Cocoa_Super(*Self, *Sel)
			ProcedureReturn Super(*Self, *Sel, Position, *Text, *Image, Flags)
		EndProcedure
		Procedure Native_AddGadgetItem3(*this.PB_Gadget, Position.l, Text.s, *Image, Flags.l)
			Protected Super.Cocoa_Q_LIIL = Cocoa_Super(*this\Functions, Sel_AddGadgetItem)
			ProcedureReturn Super(*this\Functions, Sel_AddGadgetItem, Position, Cocoa_NSString(Text), *Image, Flags)
		EndProcedure
		Procedure Native_AddGadgetItem2(*this.PB_Gadget, Position.l, Text.s, *Image)
			ProcedureReturn Native_AddGadgetItem3(*this, Position, Text, *Image, 0)
		EndProcedure
		
		Global Cocoa_Scale.d
		
		Procedure.d Cocoa_BackingScale()		; the densest screen's, so a window moved onto it stays sharp
			Protected *Screens, Loop, Scale.d
			
			If Cocoa_Scale = 0
				Cocoa_Scale = 1
				*Screens = CocoaMessage(0, 0, "NSScreen screens")
				For Loop = 0 To CocoaMessage(0, *Screens, "count") - 1
					CocoaMessage(@Scale, CocoaMessage(0, *Screens, "objectAtIndex:", Loop), "backingScaleFactor")
					If Scale > Cocoa_Scale
						Cocoa_Scale = Scale
					EndIf
				Next
			EndIf
			
			ProcedureReturn Cocoa_Scale
		EndProcedure
		
		Procedure Cocoa_IvarAddress(*Object, Name.s)
			ProcedureReturn *Object + ivar_getOffset(class_getInstanceVariable(object_getClass(*Object), Name))
		EndProcedure
		
		Procedure Cocoa_Ivar(*Object, Name.s)
			ProcedureReturn PeekI(Cocoa_IvarAddress(*Object, Name))
		EndProcedure
		
		ProcedureC Imp_CreateImage(*Self, *Sel, Width.l, Height.l)		; the canvas view draws its NSImage at the image's point size, so the bitmap behind it can hold more pixels
			Protected Super.Cocoa_I_LL = Cocoa_Super(*Self, *Sel), Result, Size.CGSize, Scale.d = Cocoa_BackingScale()
			
			Result = Super(*Self, *Sel, Width * Scale, Height * Scale)
			Size\width = Width
			Size\height = Height
			CocoaMessage(0, Cocoa_Ivar(*Self, "Image"), "setSize:@", @Size)
			CocoaMessage(0, Cocoa_Ivar(*Self, "Bitmap"), "setSize:@", @Size)
			
			ProcedureReturn Result
		EndProcedure
		
		ProcedureC Imp_Dealloc(*Self, *Sel)		; the shadow dies with PB's object, whichever path freed it
			Protected *Shadow.PB_Gadget = Cocoa_Lookup(*Self), Super.Cocoa_V = Cocoa_Super(*Self, *Sel)
			If *Shadow
				DeleteMapElement(Cocoa_Shadow(), Str(*Self))
				FreeStructure(*Shadow)
			EndIf
			Super(*Self, *Sel)
		EndProcedure
		
		Global NewMap Cocoa_PropOwner.i()
		
		ProcedureC Imp_PropSentinelDealloc(*Self, *Sel)		; released as its NSWindow/NSView deallocates, before Cocoa can hand the address to a new object
			Protected Super.Cocoa_V = Cocoa_Super(*Self, *Sel)
			If FindMapElement(Cocoa_PropOwner(), Str(*Self))
				UITK_PropCleanup_Handler(Cocoa_PropOwner(), 0)
				DeleteMapElement(Cocoa_PropOwner())
			EndIf
			Super(*Self, *Sel)
		EndProcedure
		
		Procedure UITK_EnsureCleanupHook(hWnd)
			Static *Class
			Protected *Sentinel
			If hWnd And Not FindMapElement(UITK_CleanupRegistered(), Hex(hWnd))
				UITK_CleanupRegistered(Hex(hWnd)) = #True
				If *Class = 0
					*Class = objc_allocateClassPair(objc_getClass("NSObject"), "UITK_PropSentinel", 0)
					class_addMethod(*Class, sel_registerName("dealloc"), @Imp_PropSentinelDealloc(), "v@:")
					objc_registerClassPair(*Class)
				EndIf
				*Sentinel = CocoaMessage(0, CocoaMessage(0, *Class, "alloc"), "init")
				Cocoa_PropOwner(Str(*Sentinel)) = hWnd
				objc_setAssociatedObject(hWnd, @UITK_EnsureCleanupHook(), *Sentinel, 1)
				CocoaMessage(0, *Sentinel, "release")
			EndIf
		EndProcedure
		
		Procedure Cocoa_Register(*Sel, *Imp, SlotOffset = -1, *Native = 0)
			AddElement(Cocoa_Method())
			Cocoa_Method()\Sel = *Sel
			Cocoa_Method()\Imp = *Imp
			If SlotOffset >= 0
				PokeI(@NativeVT + SlotOffset, *Native)
			EndIf
		EndProcedure
		
		Cocoa_Register(Sel_FreeGadget, @Imp_FreeGadget(), OffsetOf(GadgetVT\FreeGadget), @Native_FreeGadget())
		Cocoa_Register(Sel_SetActiveGadget, @Imp_SetActiveGadget(), OffsetOf(GadgetVT\SetActiveGadget), @Native_SetActiveGadget())
		Cocoa_Register(Sel_ClearGadgetItemList, @Imp_ClearGadgetItemList(), OffsetOf(GadgetVT\ClearGadgetItemList), @Native_ClearGadgetItemList())
		Cocoa_Register(Sel_CountGadgetItems, @Imp_CountGadgetItems(), OffsetOf(GadgetVT\CountGadgetItems), @Native_CountGadgetItems())
		Cocoa_Register(Sel_GetGadgetState, @Imp_GetGadgetState(), OffsetOf(GadgetVT\GetGadgetState), @Native_GetGadgetState())
		Cocoa_Register(Sel_GetGadgetText, @Imp_GetGadgetText(), OffsetOf(GadgetVT\GetGadgetText), @Native_GetGadgetText())
		Cocoa_Register(Sel_GetGadgetFont, @Imp_GetGadgetFont(), OffsetOf(GadgetVT\GetGadgetFont), @Native_GetGadgetFont())
		Cocoa_Register(Sel_RemoveGadgetItem, @Imp_RemoveGadgetItem(), OffsetOf(GadgetVT\RemoveGadgetItem), @Native_RemoveGadgetItem())
		Cocoa_Register(Sel_RemoveGadgetColumn, @Imp_RemoveGadgetColumn(), OffsetOf(GadgetVT\RemoveGadgetColumn), @Native_RemoveGadgetColumn())
		Cocoa_Register(Sel_HideGadget, @Imp_HideGadget(), OffsetOf(GadgetVT\HideGadget), @Native_HideGadget())
		Cocoa_Register(Sel_OpenGadgetList2, @Imp_OpenGadgetList2(), OffsetOf(GadgetVT\OpenGadgetList2), @Native_OpenGadgetList2())
		Cocoa_Register(Sel_SetGadgetState, @Imp_SetGadgetState(), OffsetOf(GadgetVT\SetGadgetState), @Native_SetGadgetState())
		Cocoa_Register(Sel_SetGadgetText, @Imp_SetGadgetText(), OffsetOf(GadgetVT\SetGadgetText), @Native_SetGadgetText())
		Cocoa_Register(Sel_SetGadgetFont, @Imp_SetGadgetFont(), OffsetOf(GadgetVT\SetGadgetFont), @Native_SetGadgetFont())
		Cocoa_Register(Sel_GetGadgetAttribute, @Imp_GetGadgetAttribute(), OffsetOf(GadgetVT\GetGadgetAttribute), @Native_GetGadgetAttribute())
		Cocoa_Register(Sel_GetGadgetItemState, @Imp_GetGadgetItemState(), OffsetOf(GadgetVT\GetGadgetItemState), @Native_GetGadgetItemState())
		Cocoa_Register(Sel_GetGadgetItemData, @Imp_GetGadgetItemData(), OffsetOf(GadgetVT\GetGadgetItemData), @Native_GetGadgetItemData())
		Cocoa_Register(Sel_GetGadgetColor, @Imp_GetGadgetColor(), OffsetOf(GadgetVT\GetGadgetColor), @Native_GetGadgetColor())
		Cocoa_Register(Sel_SetGadgetAttribute, @Imp_SetGadgetAttribute(), OffsetOf(GadgetVT\SetGadgetAttribute), @Native_SetGadgetAttribute())
		Cocoa_Register(Sel_SetGadgetItemState, @Imp_SetGadgetItemState(), OffsetOf(GadgetVT\SetGadgetItemState), @Native_SetGadgetItemState())
		Cocoa_Register(Sel_SetGadgetItemData, @Imp_SetGadgetItemData(), OffsetOf(GadgetVT\SetGadgetItemData), @Native_SetGadgetItemData())
		Cocoa_Register(Sel_SetGadgetColor, @Imp_SetGadgetColor(), OffsetOf(GadgetVT\SetGadgetColor), @Native_SetGadgetColor())
		Cocoa_Register(Sel_SetGadgetItemImage, @Imp_SetGadgetItemImage(), OffsetOf(GadgetVT\SetGadgetItemImage), @Native_SetGadgetItemImage())
		Cocoa_Register(Sel_ResizeGadget, @Imp_ResizeGadget(), OffsetOf(GadgetVT\ResizeGadget), @Native_ResizeGadget())
		Cocoa_Register(Sel_AddGadgetColumn, @Imp_AddGadgetColumn(), OffsetOf(GadgetVT\AddGadgetColumn), @Native_AddGadgetColumn())
		Cocoa_Register(Sel_SetGadgetItemText, @Imp_SetGadgetItemText(), OffsetOf(GadgetVT\SetGadgetItemText), @Native_SetGadgetItemText())
		Cocoa_Register(Sel_GetGadgetItemText, @Imp_GetGadgetItemText(), OffsetOf(GadgetVT\GetGadgetItemText), @Native_GetGadgetItemText())
		Cocoa_Register(Sel_SetGadgetItemAttribute2, @Imp_SetGadgetItemAttribute2(), OffsetOf(GadgetVT\SetGadgetItemAttribute2), @Native_SetGadgetItemAttribute2())
		Cocoa_Register(Sel_GetGadgetItemAttribute2, @Imp_GetGadgetItemAttribute2(), OffsetOf(GadgetVT\GetGadgetItemAttribute2), @Native_GetGadgetItemAttribute2())
		Cocoa_Register(Sel_SetGadgetItemColor2, @Imp_SetGadgetItemColor2(), OffsetOf(GadgetVT\SetGadgetItemColor2), @Native_SetGadgetItemColor2())
		Cocoa_Register(Sel_GetGadgetItemColor2, @Imp_GetGadgetItemColor2(), OffsetOf(GadgetVT\GetGadgetItemColor2), @Native_GetGadgetItemColor2())
		Cocoa_Register(Sel_AddGadgetItem, @Imp_AddGadgetItem(), OffsetOf(GadgetVT\AddGadgetItem3), @Native_AddGadgetItem3())
		NativeVT\AddGadgetItem2 = @Native_AddGadgetItem2()
		Cocoa_Register(sel_registerName("dealloc"), @Imp_Dealloc())
		CompilerIf Not #PB_Compiler_DPIAware		; a DPI-aware build already gets Retina canvases from PB
			Cocoa_Register(Sel_CreateImage, @Imp_CreateImage())
		CompilerEndIf
		
		Procedure Cocoa_Subclass(*Class)		; one UITK_ subclass per PB functions class, no ivars added, so swapping an instance's class in place is safe
			Protected Name.s = PeekS(class_getName(*Class), -1, #PB_UTF8), SubName.s, *Sub, *Method
			
			If Left(Name, 5) = "UITK_"
				ProcedureReturn *Class
			EndIf
			
			SubName = "UITK_" + Name		; a variable, never an expression: PB 6.41's C backend double-frees a .p-ascii argument built from a string expression
			*Sub = objc_getClass(SubName)
			If *Sub = 0
				*Sub = objc_allocateClassPair(*Class, SubName, 0)
				ForEach Cocoa_Method()
					*Method = class_getInstanceMethod(*Class, Cocoa_Method()\Sel)
					If *Method
						class_addMethod(*Sub, Cocoa_Method()\Sel, Cocoa_Method()\Imp, method_getTypeEncoding(*Method))
					EndIf
				Next
				objc_registerClassPair(*Sub)
			EndIf
			
			ProcedureReturn *Sub
		EndProcedure
		
		Procedure Cocoa_IsGadget(Gadget)		; PB's IsGadget, but hands out the gadget's shadow, adopting the gadget on first sight
			Protected *Real.PB_GadgetCocoa = IsGadget(Gadget), *Shadow.PB_Gadget, Key.s
			
			If *Real = 0 Or *Real\Functions = 0
				ProcedureReturn *Real
			EndIf
			
			Key = Str(*Real\Functions)
			If FindMapElement(Cocoa_Shadow(), Key)
				ProcedureReturn Cocoa_Shadow()
			EndIf
			
			*Shadow = AllocateStructure(PB_Gadget)
			*Shadow\vt = @NativeVT
			*Shadow\Real = *Real
			*Shadow\Functions = *Real\Functions
			*Shadow\Gadget = Gadget
			Cocoa_Shadow(Key) = *Shadow
			
			object_setClass(*Real\Functions, Cocoa_Subclass(object_getClass(*Real\Functions)))
			If CocoaMessage(0, *Real\Functions, "respondsToSelector:", Sel_CreateImage)
				CocoaMessage(0, *Real\Functions, "createImage:", GadgetWidth(Gadget), "height:", GadgetHeight(Gadget))
			EndIf
			
			ProcedureReturn *Shadow
		EndProcedure
		
		Macro IsGadget(Gadget)
			Cocoa_IsGadget(Gadget)
		EndMacro
	CompilerEndIf ;}
	
	CompilerIf #PB_Compiler_OS = #PB_OS_Windows
		Prototype.l DpiForWindow(hWnd)
		Global User32Library = OpenLibrary(#PB_Any, "user32.dll")
		Global DpiForWindow.DpiForWindow = GetFunction(User32Library, "GetDpiForWindow")
		
		Procedure.d WindowScale(hWnd)		; physical pixels per point on that window's monitor, 1 when the exe isn't DPI-aware
			Protected Dpi
			
			If DpiForWindow And hWnd
				Dpi = DpiForWindow(hWnd)
			EndIf
			
			If Dpi > 0
				ProcedureReturn Dpi / 96.0
			EndIf
			ProcedureReturn DesktopResolutionX()
		EndProcedure
		
		Procedure SetWindowPosPoints(hWnd, After, X, Y, Width, Height, Flags)		; SetWindowPos_ from PB coordinates: a DPI-aware process places windows in physical pixels
			Protected Scale.d = WindowScale(hWnd)
			
			ProcedureReturn SetWindowPos_(hWnd, After, X * Scale, Y * Scale, Width * Scale, Height * Scale, Flags)
		EndProcedure
		
		Procedure UnscaledVectorFont(FontID, Size.d = 0)		; a DPI-aware LoadFont is already scaled to physical pixels: size it in points, like the canvas coordinates
			Protected Font.LOGFONT
			
			If Size = 0 And DesktopResolutionY() <> 1 And GetObject_(FontID, SizeOf(LOGFONT), @Font)
				Size = Abs(Font\lfHeight) / DesktopResolutionY()
			EndIf
			
			If Size
				VectorFont(FontID, Size)
			Else
				VectorFont(FontID)
			EndIf
		EndProcedure
		
		Macro DesktopPointX(Value)		; Desktop*() answer in pixels, PB windows are placed in points
			DesktopUnscaledX(Value)
		EndMacro
		
		Macro DesktopPointY(Value)
			DesktopUnscaledY(Value)
		EndMacro
	CompilerElse
		Macro SetWindowPosPoints(hWnd, After, X, Y, Width, Height, Flags)
			SetWindowPos_(hWnd, After, X, Y, Width, Height, Flags)
		EndMacro
		
		Macro DesktopPointX(Value)
			(Value)
		EndMacro
		
		Macro DesktopPointY(Value)
			(Value)
		EndMacro
	CompilerEndIf
	
	Global CurrentVectorFont, CurrentVectorFontSize.d
	
	Procedure CachedVectorFont(FontID, Size.d = 0)		; GDI+ rebuilds the font on every VectorFont call, ~10 us
		If FontID <> CurrentVectorFont Or Size <> CurrentVectorFontSize
			CurrentVectorFont = FontID
			CurrentVectorFontSize = Size
			CompilerIf #PB_Compiler_OS = #PB_OS_Windows
				UnscaledVectorFont(FontID, Size)
			CompilerElse
				If Size
					VectorFont(FontID, Size)
				Else
					VectorFont(FontID)
				EndIf
			CompilerEndIf
		EndIf
	EndProcedure
	
	Procedure StartVectorSession(Output)		; a new session starts on the default font
		CurrentVectorFont = 0
		ProcedureReturn StartVectorDrawing(Output)
	EndProcedure
	
	Procedure StopVectorSession()
		CurrentVectorFont = 0
		StopVectorDrawing()
	EndProcedure
	
	Procedure RestoreVectorSession()		; RestoreVectorState brings back the saved font
		CurrentVectorFont = 0
		RestoreVectorState()
	EndProcedure
	
	Macro VectorFont(FontID, Size = 0)
		CachedVectorFont(FontID, Size)
	EndMacro
	
	Macro StartVectorDrawing(Output)
		StartVectorSession(Output)
	EndMacro
	
	Macro StopVectorDrawing()
		StopVectorSession()
	EndMacro
	
	Macro RestoreVectorState()
		RestoreVectorSession()
	EndMacro
	
	CompilerIf #PB_Compiler_OS = #PB_OS_Windows
		#CanvasMouseInPixels = #True
	CompilerElseIf #PB_Compiler_OS = #PB_OS_MacOS
		#CanvasMouseInPixels = #PB_Compiler_DPIAware		; PB reports physical pixels, gadgets lay out in points
	CompilerElse
		#CanvasMouseInPixels = #False
	CompilerEndIf
	
	Procedure.d CanvasScale(Gadget)		; canvas bitmap pixels per point
		CompilerIf #PB_Compiler_OS = #PB_OS_MacOS
			Protected *this.PB_Gadget = IsGadget(Gadget)
			
			If *this And GadgetWidth(Gadget) > 0 And CocoaMessage(0, *this\Functions, "respondsToSelector:", Sel_CreateImage)
				ProcedureReturn PeekL(Cocoa_IvarAddress(*this\Functions, "ImageWidth")) / GadgetWidth(Gadget)
			EndIf
		CompilerElseIf #PB_Compiler_OS = #PB_OS_Windows
			If IsGadget(Gadget)
				ProcedureReturn WindowScale(GadgetID(Gadget))
			EndIf
		CompilerEndIf
		
		ProcedureReturn 1
	EndProcedure
	
	Procedure StartCanvasVectorDrawing(Gadget)		; in points, whatever the canvas bitmap's density
		Protected Scale.d = CanvasScale(Gadget), Result = StartVectorDrawing(CanvasVectorOutput(Gadget))
		
		If Result And Scale <> 1 And GadgetWidth(Gadget) > 0 And GadgetHeight(Gadget) > 0
			ScaleCoordinates(VectorOutputWidth() / GadgetWidth(Gadget), VectorOutputHeight() / GadgetHeight(Gadget))
		EndIf
		
		ProcedureReturn Result
	EndProcedure
	
	Enumeration ;DragState
		#Drag_None
		#Drag_Init
		#Drag_Active
	EndEnumeration
	
	Prototype Redraw(*GadgetData)
	Prototype EventHandler(*this.PB_Gadget, *Event.Event)
	
	Structure GadgetData
		VT.GadgetVT ;Must be the first element of this structure!
		*OriginalVT.GadgetVT
		*this.PB_Gadget
		Gadget.i
		*BaseTheme.Theme	; the theme the gadget's own copy was taken from: what #PB_Default restores
		*MetaGadget
		Border.b
		
		OriginX.i
		OriginY.i
		Width.i
		Height.i
		
		State.i
		
		MouseState.b
		
		SupportedEvent.b[#__EVENTSIZE]
		
		HMargin.w
		VMargin.w
		
		CornerType.a
		
		*ThemeData.Theme
		
		Redraw.Redraw
		EventHandler.EventHandler
		TextBlock.Text
		ParentWindow.i
		
		Freeze.b
		Enabled.b
		
		*DefaultEventHandler
		
		DropHover.i
	EndStructure
	
	Enumeration ;Menu types
		#Item
		#Separator
	EndEnumeration
	
	Structure MenuItem
		Type.b
		Text.Text
		Shortcut.Text		; the key column, right-aligned against the menu's edge; empty text = no shortcut
		ID.i
		Disabled.b
		SubMenu.i			; window of another FlatMenu, unfolded beside this entry on hover; 0 = plain item
	EndStructure
	
	Structure FlatMenu
		Window.i
		Canvas.i
		OwnerWindow.i	; the window #PB_Event_Menu reports, as a native menu would; -1 when unknown
		Height.i
		Width.i
		State.i
		ItemHeight.i
		FontID.i
		Border.i
		ParentMenu.i		; menu this one is currently unfolded from, 0 when root / standalone
		OpenSubMenu.i		; currently unfolded child menu, 0 when none
		Theme.Theme
		List Item.MenuItem()
	EndStructure
	
	Global MenuWindow
	Global FlatMenuPressed	; the FlatMenu whose canvas took a press whose click is still to come
	Global AccessibilityMode = #False
	Global LightTheme.Theme, DarkTheme.Theme, *DefaultTheme.Theme
	CompilerIf #PB_Compiler_OS = #PB_OS_MacOS		; Cocoa sizes are 1pt = 1px where Windows is 9pt = 12px, so each size is scaled by 4/3
		Global DefaultFont = FontID(LoadFont(#PB_Any, "Helvetica Neue", 12, #PB_Font_HighQuality))
		Global BoldFont = FontID(LoadFont(#PB_Any, "Helvetica Neue", 9, #PB_Font_HighQuality | #PB_Font_Bold))
		Global IconFont = FontID(LoadFont(#PB_Any, "Apple Symbols", 13, #PB_Font_HighQuality))
		#Glyph_ChevronUp = "▴"
		#Glyph_ChevronDown = "▾"
		#Glyph_Edit = "✎"
		#Shortcut_Erase = #PB_Shortcut_Back			; a Mac keyboard's delete key: what removes a selection there
		#Modifier_Shortcut = #PB_Canvas_Command		; the Mac's shortcut and multi-select key (Ctrl-click is a right click there)
	CompilerElseIf #PB_Compiler_OS = #PB_OS_Linux	; Windows' point sizes: GTK sizes a point as Windows does, not as Cocoa's 1pt = 1px
		Global DefaultFont = FontID(LoadFont(#PB_Any, "Sans", 9, #PB_Font_HighQuality))
		Global BoldFont = FontID(LoadFont(#PB_Any, "Sans", 7, #PB_Font_HighQuality | #PB_Font_Bold))
		Global IconFont = FontID(LoadFont(#PB_Any, "Sans", 10, #PB_Font_HighQuality))
		#Glyph_ChevronUp = "▴"
		#Glyph_ChevronDown = "▾"
		#Glyph_Edit = "✎"
		#Modifier_Shortcut = #PB_Canvas_Control
		#Shortcut_Erase = #PB_Shortcut_Delete
	CompilerElse
		Global DefaultFont = FontID(LoadFont(#PB_Any, "Segoe UI", 9, #PB_Font_HighQuality))
		Global BoldFont = FontID(LoadFont(#PB_Any, "Segoe UI Black", 7, #PB_Font_HighQuality))
		Global IconFont = FontID(LoadFont(#PB_Any, "Segoe MDL2 Assets", 10, #PB_Font_HighQuality))
		#Glyph_ChevronUp = ""
		#Glyph_ChevronDown = ""
		#Glyph_Edit = ""
		#Modifier_Shortcut = #PB_Canvas_Control
		#Shortcut_Erase = #PB_Shortcut_Delete
	CompilerEndIf
	Global NewMap GadgetHandler()
	
	Prototype ItemRedraw(*Item, X, Y, Width, Height, State, *Theme.Theme)
	
	#Drag_Distance = 7
	;}
	
	;{ Default themes
	With LightTheme 
		\WindowColor = SetAlpha($F0F0F0, 255)
		
		\BackColor[#Cold]		= SetAlpha($F0F0F0, 255)
		\BackColor[#Warm]		= SetAlpha($F2E6D8, 255)
		\BackColor[#Hot]		= SetAlpha($F3DCC0, 255)
		\BackColor[#Disabled]	= SetAlpha($F0F0F0, 255)
		
		\FrontColor[#Cold]		= SetAlpha($ADADAD, 255)
		\FrontColor[#Warm]		= SetAlpha($999999, 255)
		\FrontColor[#Hot]		= SetAlpha($999999, 255)
		
		\ShadeColor[#Cold]		= SetAlpha($DEDEDE, 255)
		\ShadeColor[#Warm]		= SetAlpha($D3D3D3, 255)
		\ShadeColor[#Hot]		= SetAlpha($C4C4C4, 255)
		\ShadeColor[#Disabled]	= SetAlpha($F0F0F0, 255)
		
		\LineColor[#Cold]		= SetAlpha($ADADAD, 255)
		\LineColor[#Warm]		= SetAlpha($F6C890, 255)
		\LineColor[#Hot]		= SetAlpha($F6C890, 255)
		\LineColor[#Disabled]	= SetAlpha($ADADAD, 255)
		
		\TextColor[#Cold] 		= SetAlpha($000000, 255)
		\TextColor[#Warm]		= SetAlpha($000000, 255)
		\TextColor[#Hot]		= SetAlpha($000000, 255)
		\TextColor[#Disabled]	= SetAlpha($808080, 255)
		
		\Special1[#Cold]		= SetAlpha($3E3CD8, 255)
		\Special1[#Warm]		= SetAlpha($6563E0, 255)
		\Special1[#Hot]			= SetAlpha($6563E0, 255)
		
		\Special2[#Cold]		= SetAlpha($5DA53A, 255)
		\Special2[#Warm]		= SetAlpha($8BD06B, 255)
		\Special2[#Hot]			= SetAlpha($8BD06B, 255)
		
		\Special3[#Cold]		= SetAlpha($F26558, 255)
		\Special3[#Warm]		= SetAlpha($F58479, 255)
		\Special3[#Hot]			= SetAlpha($F58479, 255)
		
		\Highlight				= #OpaqueWhite
		\WindowTitle			= #OpaqueWhite
		
		\CornerRadius			= 4
	EndWith
	
	With DarkTheme
		\WindowColor			= SetAlpha($3F3936, 255)
		
		\BackColor[#Cold]		= SetAlpha($3F3936, 255)
		\BackColor[#Warm]		= SetAlpha($4C4744, 255)
		\BackColor[#Hot]		= SetAlpha($5C5754, 255)
		\BackColor[#Disabled]	= SetAlpha($3F3936, 255)
		
		\FrontColor[#Cold]		= SetAlpha($87827E, 255)
		\FrontColor[#Warm]		= SetAlpha($99938F, 255)
		\FrontColor[#Hot]		= SetAlpha($99938F, 255)
		
		\ShadeColor[#Cold]		= SetAlpha($4C4744, 255)
		\ShadeColor[#Warm]		= SetAlpha($5C544F, 255)
		\ShadeColor[#Hot]		= SetAlpha($706A67, 255)
		\ShadeColor[#Disabled]	= SetAlpha($3F3936, 255)
		
		\LineColor[#Cold]		= SetAlpha($87827E, 255)
		\LineColor[#Warm]		= SetAlpha($A5A3A2, 255)
		\LineColor[#Hot]		= SetAlpha($A5A3A2, 255)
		\LineColor[#Disabled]	= SetAlpha($87827E, 255)
		
		\TextColor[#Cold]	 	= SetAlpha($FBFAFA, 255)
		\TextColor[#Warm]		= #OpaqueWhite
		\TextColor[#Hot]		= #OpaqueWhite
		\TextColor[#Disabled]	= SetAlpha($808080, 255)
		
		\Special1[#Cold]		= SetAlpha($3E3CD8, 255)
		\Special1[#Warm]		= SetAlpha($6563E0, 255)
		\Special1[#Hot]			= SetAlpha($6563E0, 255)
		
		\Special2[#Cold]		= SetAlpha($5DA53A, 255)
		\Special2[#Warm]		= SetAlpha($8BD06B, 255)
		\Special2[#Hot]			= SetAlpha($8BD06B, 255)
		
		\Special3[#Cold]		= SetAlpha($F26558, 255)
		\Special3[#Warm]		= SetAlpha($F58479, 255)
		\Special3[#Hot]			= SetAlpha($F58479, 255)
		
		\Highlight				= #OpaqueWhite
		\WindowTitle			= SetAlpha($252220, 255)
		
		\CornerRadius			= 4
	EndWith
	
	*DefaultTheme = @LightTheme
	
	Procedure SetDarkMode(State)
		If State = #True
			*DefaultTheme = @DarkTheme
		Else
			*DefaultTheme = @LightTheme
		EndIf
	EndProcedure
	
	Procedure GetCurrentTheme()
		ProcedureReturn *DefaultTheme
	EndProcedure
	
	Procedure.i GadgetParentWindow(Gadget)
		Protected *this.PB_Gadget = IsGadget(Gadget)
		Protected *GadgetData.GadgetData
		
		If *this = 0 Or FindMapElement(GadgetHandler(), Str(GadgetID(Gadget))) = 0
			ProcedureReturn -1
		EndIf
		*GadgetData = *this\vt
		ProcedureReturn *GadgetData\ParentWindow
	EndProcedure
	
	Procedure.i GetGadgetTheme(Gadget)
		Protected *this.PB_Gadget = IsGadget(Gadget)
		Protected *GadgetData.GadgetData
		
		If *this = 0 Or FindMapElement(GadgetHandler(), Str(GadgetID(Gadget))) = 0
			ProcedureReturn 0	; not one of ours: its vt is not a GadgetData
		EndIf
		*GadgetData = *this\vt
		ProcedureReturn *GadgetData\ThemeData
	EndProcedure
	
	Procedure SetCurrentTheme(*Theme.Theme)
		*DefaultTheme = *Theme
	EndProcedure
	;}
	
	;General:
	;{ Shared
	CompilerIf #PB_Compiler_OS = #PB_OS_Windows
		Import ""
			PB_Object_EnumerateStart(Object)
			PB_Object_EnumerateNext(Object,*ID.Integer)
			PB_Object_EnumerateAbort(Object)
			PB_Window_Objects.i
		EndImport
	CompilerElse
		ImportC ""
			PB_Object_EnumerateStart(Object)
			PB_Object_EnumerateNext(Object,*ID.Integer)
			PB_Object_EnumerateAbort(Object)
			PB_Window_Objects.i
		EndImport
	CompilerEndIf
	
	;Declaration
	Declare RemoveGadgetTimers(*Gadget)	; body lives in the Timer section; used by the Free procedures above it
	Declare.s FlatMenu_NativeLabel(*Item.MenuItem)	; …and this one in the Menu section, used by AddWindowMenu above it
	
	; Math
	Procedure DrawFold(X, Y, Size, Folded)
		Protected CX.d = X + Size * 0.5, CY.d = Y + Size * 0.5
		
		If Folded
			MovePathCursor(CX - 2.5, CY - 4)
			AddPathLine(CX + 3.5, CY)
			AddPathLine(CX - 2.5, CY + 4)
		Else
			MovePathCursor(CX - 4, CY - 2.5)
			AddPathLine(CX + 4, CY - 2.5)
			AddPathLine(CX, CY + 3.5)
		EndIf
		
		ClosePath()
		FillPath()
	EndProcedure
	
	Procedure IndexAfterInsert(Index, Position)
		If Index > -1 And Position <= Index
			ProcedureReturn Index + 1
		EndIf
		ProcedureReturn Index
	EndProcedure
	
	Procedure IndexAfterRemove(Index, Position, Count = 1)	; -1 when the index was one of the removed items
		If Index >= Position + Count
			ProcedureReturn Index - Count
		ElseIf Index >= Position
			ProcedureReturn -1
		EndIf
		ProcedureReturn Index
	EndProcedure
	
	Procedure Clamp(Value, Min, Max)
		If Value < Min
			Value = Min
		EndIf
		
		If Value > Max
			Value = Max
		EndIf
		
		ProcedureReturn Value
	EndProcedure
	
	Procedure Min(A, B)
		If A > B
			ProcedureReturn B
		EndIf
		ProcedureReturn A
	EndProcedure
	
	Procedure Max(A, B)
		If A < B
			ProcedureReturn B
		EndIf
		ProcedureReturn A
	EndProcedure
	
	Procedure.f MinF(A.f, B.f)
		If A < B
			ProcedureReturn A
		EndIf
		ProcedureReturn B
	EndProcedure
	
	Procedure.f MaxF(A.f, B.f)
		If A > B
			ProcedureReturn A
		EndIf
		ProcedureReturn B
	EndProcedure
	
	; Misc
	Procedure CurrentWindow()
		Protected Window = -1, Found = -1, Handle = UseGadgetList(0)
		
		If PB_Window_Objects = 0
			ProcedureReturn -1
		EndIf
		While Handle
			PB_Object_EnumerateStart(PB_Window_Objects)
			While PB_Object_EnumerateNext(PB_Window_Objects, @Window)
				If WindowID(Window) = Handle
					Found = Window
					Break
				EndIf
			Wend
			PB_Object_EnumerateAbort(PB_Window_Objects)
			If Found >= 0
				Break
			EndIf
			CompilerIf #PB_Compiler_OS = #PB_OS_Windows
				Handle = GetParent_(Handle)	; a container: try whatever holds it
			CompilerElse
				Handle = 0
			CompilerEndIf
		Wend
		
		ProcedureReturn Found
	EndProcedure
	
	; Drawing functions
	#TextBlock_ImageMargin = 4
	#TextBlock_Ellipsis$ = "…"	; U+2026, one glyph rather than three dots - and a literal, so this file must keep its BOM
	
	Procedure AddPathRoundedBox(X, Y, Width, Height, Radius, Type = #Corner_All)
		
		Select Type
			Case #Corner_All
				MovePathCursor(X, Y + Radius + 1)
				AddPathArc(X, Y + Height, X + Width, Y + Height, Radius)
				AddPathArc(X + Width, Y + Height, X + Width, Y, Radius)
				AddPathArc(X + Width, Y, X, Y, Radius)
				AddPathArc(X, Y, X, Y + Height, Radius)
				ClosePath()
				
			Case #Corner_Top
				MovePathCursor(X, Y + Height)
				AddPathArc(X, Y, X + Width,Y, Radius)
				AddPathArc(X + Width, Y, X + Width, Y + Height, Radius)
				AddPathLine(X + Width, Y + Height)
				ClosePath()
				
			Case #Corner_Bottom
				MovePathCursor(X, Y)
				AddPathLine(X + Width, Y)
				AddPathArc(X + Width, Y + Height, X, Y + Height, Radius)
				AddPathArc(X, Y + Height, X, Y, Radius)
				ClosePath()
				
			Case #Corner_Left
				MovePathCursor(X + Width, Y + Height)
				AddPathArc(X, Y + Height, X, Y, Radius)
				AddPathArc(X, Y, X + Width, Y, Radius)
				AddPathLine(X + Width, Y)
				ClosePath()
				
			Case #Corner_Right
				MovePathCursor(X, Y)
				AddPathArc(X + Width, Y, X + Width, Y + Height, Radius)
				AddPathArc(X + Width, Y + Height, X, Y + Height, Radius)
				AddPathLine(X, Y + Height)
				ClosePath()
				
			Case #Corner_TopLeft
				MovePathCursor(X, Y + Height)
				AddPathArc(X, Y, X + Width, Y, Radius)
				AddPathLine(X + Width, Y)
				AddPathLine(X + Width, Y + Height)
				AddPathLine(X, Y + Height)
				ClosePath()
				
			Case #Corner_TopRight
				MovePathCursor(X, Y + Height)
				AddPathLine(X, Y)
				AddPathArc(X + Width, Y, X + Width, Y + Height, Radius)
				AddPathLine(X + Width, Y + Height)
				ClosePath()
				
			Case #Corner_BottomLeft
				MovePathCursor(X, Y)
				AddPathLine(X + Width, Y)
				AddPathLine(X + Width, Y + Height)
				AddPathArc(X, Y + Height, X, Y, Radius)
				ClosePath()
				
			Case #Corner_BottomRight
				MovePathCursor(X, Y)
				AddPathLine(X + Width, Y)
				AddPathArc(X + Width, Y + Height, X, Y + Height, Radius)
				AddPathLine(X, Y + Height)
				ClosePath()
				
			Case #Corner_TopLeftBottomRight
				MovePathCursor(X, Y + Height)
				AddPathArc(X, Y, X + Width, Y, Radius)
				AddPathLine(X + Width, Y)
				AddPathArc(X + Width, Y + Height, X, Y + Height, Radius)
				ClosePath()
				
			Case #Corner_TopRightBottomLeft
				MovePathCursor(X, Y)
				AddPathArc(X + Width, Y, X + Width, Y + Height, Radius)
				AddPathLine(X + Width, Y + Height)
				AddPathArc(X, Y + Height, X, Y, Radius)
				ClosePath()
				
		EndSelect
	EndProcedure
	
	; Cross-platform image-dimension lookup. Replaces the Win32 BITMAP+GetObject_ pattern.
	; ImageID is whatever PB returns from ImageID(): HBITMAP on Windows, GdkPixbuf* on Linux.
	Structure UITK_BitmapInfo
		bmWidth.l
		bmHeight.l
	EndStructure
	
	; gdk_pixbuf_get_width/height moved into the consolidated Linux ImportC at the top
	; of Module UITK (alongside g_signal_connect_data and the Phase-4 GTK surface).
	
	Global NewMap SvgIconSize.l()	; an SVG icon's size in points, by handle: on a scaled screen it is rendered finer than that
	
	Procedure UITK_GetImageSize(ImageHandle, *bmp.UITK_BitmapInfo)
		*bmp\bmWidth  = 0
		*bmp\bmHeight = 0
		If Not ImageHandle : ProcedureReturn : EndIf
		CompilerIf #PB_Compiler_OS = #PB_OS_Windows
			Protected wbmp.BITMAP
			GetObject_(ImageHandle, SizeOf(BITMAP), @wbmp)
			*bmp\bmWidth  = wbmp\bmWidth
			*bmp\bmHeight = wbmp\bmHeight
			If MapSize(SvgIconSize()) And FindMapElement(SvgIconSize(), Str(ImageHandle))
				If wbmp\bmWidth = Round(SvgIconSize() * DesktopResolutionX(), #PB_Round_Nearest)	; else the handle went to another bitmap
					*bmp\bmWidth  = SvgIconSize()
					*bmp\bmHeight = SvgIconSize()
				Else
					DeleteMapElement(SvgIconSize())
				EndIf
			EndIf
		CompilerElseIf #PB_Compiler_OS = #PB_OS_MacOS
			Protected Size.NSSize		; ImageID is an NSImage*
			CocoaMessage(@Size, ImageHandle, "size")
			*bmp\bmWidth  = Size\width
			*bmp\bmHeight = Size\height
		CompilerElse
			; ImageID on Linux is a GdkPixbuf*
			*bmp\bmWidth  = gdk_pixbuf_get_width(ImageHandle)
			*bmp\bmHeight = gdk_pixbuf_get_height(ImageHandle)
		CompilerEndIf
	EndProcedure
	
	Procedure DrawImageInPoints(ImageID, Alpha = 255)	; at UITK_GetImageSize's size, so an SVG icon stays sharp on a scaled screen
		CompilerIf #PB_Compiler_OS = #PB_OS_Windows
			Protected Size.UITK_BitmapInfo
			UITK_GetImageSize(ImageID, @Size)
			DrawVectorImage(ImageID, Alpha, Size\bmWidth, Size\bmHeight)
		CompilerElse
			DrawVectorImage(ImageID, Alpha)
		CompilerEndIf
	EndProcedure
	
	Procedure RenderSvgIcon(Svg.s, Size, Color)
		Protected Result, Pos, ViewBox.s, Path.s, Pixels = Size
		Protected VbX.f, VbY.f, VbW.f = 24, VbH.f = 24
		
		CompilerIf #PB_Compiler_OS = #PB_OS_Windows
			Pixels = Round(Size * DesktopResolutionX(), #PB_Round_Nearest)
		CompilerEndIf
		
		If Svg
			; viewBox="minX minY width height" - Material Symbols use "0 -960 960 960", older Material Icons "0 0 24 24".
			Pos = FindString(Svg, "viewBox=" + Chr(34))
			If Pos
				ViewBox = ReplaceString(StringField(Mid(Svg, Pos + 9), 1, Chr(34)), ",", " ")
				VbX = ValF(StringField(ViewBox, 1, " "))
				VbY = ValF(StringField(ViewBox, 2, " "))
				VbW = ValF(StringField(ViewBox, 3, " "))
				VbH = ValF(StringField(ViewBox, 4, " "))
			EndIf
			
			If VbW > 0 And VbH > 0
				If Alpha(Color) = 0
					Color = SetAlpha(Color, 255)
				EndIf
				
				Result = CreateImage(#PB_Any, Pixels, Pixels, 32, #PB_Image_Transparent)
				If Result And StartVectorDrawing(ImageVectorOutput(Result))
					ScaleCoordinates(Pixels / VbW, Pixels / VbH)
					TranslateCoordinates(-VbX, -VbY)
					
					Pos = FindString(Svg, " d=" + Chr(34))
					While Pos
						Path = StringField(Mid(Svg, Pos + 4), 1, Chr(34))
						AddPathSegments(Path)
						Pos = FindString(Svg, " d=" + Chr(34), Pos + Len(Path) + 4)
					Wend
					
					VectorSourceColor(Color)
					FillPath(#PB_Path_Winding)
					StopVectorDrawing()
					If Pixels <> Size
						SvgIconSize(Str(ImageID(Result))) = Size
					EndIf
				ElseIf Result
					FreeImage(Result)
					Result = 0
				EndIf
			EndIf
		EndIf
		
		ProcedureReturn Result
	EndProcedure
	
	Procedure LoadSvgIcon(FileName.s, Size, Color)
		Protected File = ReadFile(#PB_Any, FileName), Svg.s
		
		If File
			Svg = ReadString(File, #PB_UTF8 | #PB_File_IgnoreEOL)
			CloseFile(File)
		EndIf
		
		ProcedureReturn RenderSvgIcon(Svg, Size, Color)
	EndProcedure
	
	Procedure CatchSvgIcon(*Buffer, BufferLength, Size, Color)
		If *Buffer
			ProcedureReturn RenderSvgIcon(PeekS(*Buffer, BufferLength, #PB_UTF8 | #PB_ByteLength), Size, Color)
		EndIf
	EndProcedure
	
	Global MeasuringImage
	Global MeasuringDepth
	
	Procedure.s TextBlock_Ellipsise(Text.s, Width, Force = #False)
		Protected Low, High = Len(Text), Middle, Best
		
		If Not Force And VectorTextWidth(Text) <= Width
			ProcedureReturn Text
		EndIf
		
		While Low <= High
			Middle = (Low + High) / 2
			If VectorTextWidth(Left(Text, Middle) + #TextBlock_Ellipsis$) <= Width
				Best = Middle
				Low = Middle + 1
			Else
				High = Middle - 1
			EndIf
		Wend
		
		ProcedureReturn Left(Text, Best) + #TextBlock_Ellipsis$	; Best 0 leaves the ellipsis alone, which still says there is something here
	EndProcedure
	
	Procedure PrepareVectorTextBlock(*TextData.Text)
		Protected String.s, Word.s, NewList StringList.s(), Loop, Count, TextHeight, MaxLine, Width, FinalWidth, TextWidth, LineCount, Spent, HBitmap.UITK_BitmapInfo
		
		*TextData\RequiredHeight = 0
		*TextData\RequiredWidth = 0
		*TextData\Text = ""
		
		String = ReplaceString(*TextData\OriginalText, #CRLF$, #CR$)
		String = ReplaceString(String, #LF$, #CR$)
		
		Count = CountString(String, #CR$) + 1
		
		If MeasuringDepth = 0
			If Not IsImage(MeasuringImage)
				MeasuringImage = CreateImage(#PB_Any, 10, 19)
			EndIf
			StartVectorDrawing(ImageVectorOutput(MeasuringImage))
		EndIf
		VectorFont(*TextData\FontID, *TextData\FontScale)
		TextHeight = VectorTextHeight("a")
		MaxLine = Floor(*TextData\Height / TextHeight)
		
		*TextData\RequiredHeight = TextHeight * Count
		
		For Loop = 1 To Count
			AddElement(StringList())
			StringList() = Trim(StringField(String, Loop, #CR$))
			TextWidth = VectorTextWidth(StringList())
			If TextWidth > *TextData\RequiredWidth
				*TextData\RequiredWidth = TextWidth
			EndIf
		Next
		
		If *TextData\Image
			UITK_GetImageSize(*TextData\Image, @HBitmap)
			If Trim(*TextData\OriginalText) <> ""		; the margin is the gap to the text; an icon-only
				HBitmap\bmWidth + #TextBlock_ImageMargin; block has none, so don't let it push the image off-centre
			EndIf
			*TextData\RequiredWidth + HBitmap\bmWidth
		EndIf
		
		Width = *TextData\Width - HBitmap\bmWidth
		
		If *TextData\LineLimit > 0
			MaxLine = Min(MaxLine, *TextData\LineLimit)
		EndIf
		
		ForEach StringList()
			String = ""
			Count = CountString(StringList(), " ") + 1
			
			For Loop = 1 To Count
				Word = StringField(StringList(), Loop, " ")
				
				If VectorTextWidth(String + Word) > Width
					String = Trim(String)
					Spent = #False
					
					If LineCount + 1 >= MaxLine	; the last line we may draw, and words still to come
						String = TextBlock_Ellipsise(Trim(String + " " + Word), Width)
						Spent = #True
					ElseIf String = ""	; a word wider than the block itself, with lines to spare.
						String = TextBlock_Ellipsise(Word, Width)
						Spent = #True
					EndIf
					
					TextWidth = VectorTextWidth(String)
					
					If TextWidth > FinalWidth
						FinalWidth = TextWidth
					EndIf
					
					*TextData\Text + String
					LineCount + 1
					String = ""
					
					If LineCount >= MaxLine
						Break 2
					EndIf
					*TextData\Text + #CRLF$
					
					If Spent
						Continue
					EndIf
				EndIf
				
				String + Word + " "
			Next
			
			String = Trim(String)
			
			If String <> ""
				String = Trim(String)
				If LineCount + 1 >= MaxLine And ListIndex(StringList()) < ListSize(StringList()) - 1
					String = TextBlock_Ellipsise(String, Width, #True)
				EndIf
				
				TextWidth = VectorTextWidth(String)
				
				If TextWidth > FinalWidth
					FinalWidth = TextWidth
				EndIf
				
				*TextData\Text + String
				LineCount + 1
				If LineCount >= MaxLine
					Break
				EndIf
				
				*TextData\Text + #CRLF$
			EndIf
		Next
		
		If *TextData\VAlign = #VAlignCenter
			*TextData\ImageY = (*TextData\Height - HBitmap\bmHeight) * 0.5
			*TextData\TextY = (*TextData\Height - LineCount * TextHeight) * 0.55 - 2
		ElseIf *TextData\VAlign = #VAlignBottom
			*TextData\TextY = *TextData\Height - LineCount * TextHeight
			*TextData\ImageY = *TextData\Height - HBitmap\bmHeight
		Else 
			*TextData\TextY = 0
			*TextData\ImageY = 0
		EndIf
		
		If *TextData\HAlign = #HAlignCenter
			
			*TextData\ImageX = (Width - FinalWidth) * 0.5
			*TextData\TextX = HBitmap\bmWidth * 0.5
			*TextData\VectorAlign = #PB_VectorParagraph_Center
		ElseIf *TextData\HAlign = #HAlignRight
			*TextData\ImageX = Width + #TextBlock_ImageMargin
			*TextData\TextX = - HBitmap\bmWidth
			*TextData\VectorAlign =  #PB_VectorParagraph_Right
		Else
			*TextData\ImageX = 0
			*TextData\TextX = HBitmap\bmWidth
			*TextData\VectorAlign =  #PB_VectorParagraph_Left
		EndIf
		
		*TextData\RequiredWidth + 1
		*TextData\Dirty = #False
		
		If MeasuringDepth = 0
			StopVectorDrawing()
		EndIf
	EndProcedure
	
	Procedure TextBlock_Ensure(*TextData.Text)
		If *TextData\Dirty
			PrepareVectorTextBlock(*TextData)
		EndIf
	EndProcedure
	
	Procedure DrawVectorTextBlock(*TextData.Text, X, Y, Alpha = 255)
		MovePathCursor(X + *TextData\TextX, Y + *TextData\TextY, #PB_Path_Default)
		
		VectorFont(*TextData\FontID, *TextData\FontScale)
		
		DrawVectorParagraph(*TextData\Text, *TextData\Width, *TextData\Height, *TextData\VectorAlign)
		
		If *TextData\Image
			MovePathCursor(X + *TextData\ImageX, Y + *TextData\ImageY, #PB_Path_Default)
			DrawImageInPoints(*TextData\Image, Alpha)
		EndIf
		
	EndProcedure
	
	Procedure Disable(Gadget, State)
		Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.GadgetData = *this\vt
		
		DisableGadget(Gadget, State)
		*GadgetData\Enabled = Bool(Not State)
		*GadgetData\MouseState = #Cold
		RedrawObject()
	EndProcedure
	
	Procedure Freeze(Gadget, State)
		Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.GadgetData = *this\vt
		
		*GadgetData\Freeze = Bool(State)
		RedrawObject()
	EndProcedure
	
	Procedure BeginMeasuring()
		If MeasuringDepth = 0
			If Not IsImage(MeasuringImage)
				MeasuringImage = CreateImage(#PB_Any, 10, 19)
			EndIf
			StartVectorDrawing(ImageVectorOutput(MeasuringImage))
		EndIf
		MeasuringDepth + 1
	EndProcedure
	
	Procedure EndMeasuring()
		If MeasuringDepth > 0
			MeasuringDepth - 1
			If MeasuringDepth = 0
				StopVectorDrawing()
			EndIf
		EndIf
	EndProcedure
	
	Procedure EditGadgetItemText(Gadget)
		Protected Event.Event, *this.PB_Gadget = IsGadget(Gadget), *GadgetData.GadgetData = *this\vt
		
		SetActiveGadget(Gadget)
		Event\EventType = #KeyDown
		Event\Param = #PB_Shortcut_F2
		*GadgetData\EventHandler(*GadgetData, Event)
	EndProcedure
	
	; Flip the focused row's eye, exactly as clicking it does - the gadget maps
	; Space to that, so this drives the real path rather than a copy of it.
	Procedure ToggleGadgetItemVisibility(Gadget)
		Protected Event.Event, *this.PB_Gadget = IsGadget(Gadget), *GadgetData.GadgetData = *this\vt
		
		Event\EventType = #KeyDown
		Event\Param = #PB_Shortcut_Space
		*GadgetData\EventHandler(*GadgetData, Event)
	EndProcedure
	
	; Default functions
	; #Color_* constant -> byte offset of the matching slot inside a Theme structure.
	; One shared table instead of four hand-written 30-case Selects (gadget / window x get / set).
	Global NewMap ThemeColorOffset.i()
	
	Macro MapThemeColorRow(ColorConstant, Field)
		ThemeColorOffset(Str(ColorConstant#_Cold))     = OffsetOf(Theme\Field) + #Cold * SizeOf(Long)
		ThemeColorOffset(Str(ColorConstant#_Warm))     = OffsetOf(Theme\Field) + #Warm * SizeOf(Long)
		ThemeColorOffset(Str(ColorConstant#_Hot))      = OffsetOf(Theme\Field) + #Hot * SizeOf(Long)
		ThemeColorOffset(Str(ColorConstant#_Disabled)) = OffsetOf(Theme\Field) + #Disabled * SizeOf(Long)
	EndMacro
	
	MapThemeColorRow(#Color_Back, BackColor)
	MapThemeColorRow(#Color_Text, TextColor)
	MapThemeColorRow(#Color_Shade, ShadeColor)
	MapThemeColorRow(#Color_Line, LineColor)
	MapThemeColorRow(#Color_Special1, Special1)
	MapThemeColorRow(#Color_Special2, Special2)
	MapThemeColorRow(#Color_Special3, Special3)
	ThemeColorOffset(Str(#Color_Parent))       = OffsetOf(Theme\WindowColor)
	ThemeColorOffset(Str(#Color_WindowBorder)) = OffsetOf(Theme\WindowTitle)
	
	CompilerIf #PB_EventType_RightDoubleClick <> #PB_EventType_LeftClick + (#RightDoubleClick - #LeftClick) Or #PB_EventType_MouseWheel <> #PB_EventType_MouseEnter + (#MouseWheel - #MouseEnter) Or #PB_EventType_Input <> #PB_EventType_MouseEnter + (#Input - #MouseEnter)
		CompilerError "PB's canvas #PB_EventType_* layout changed - review Default_EventHandle's range translation."
	CompilerEndIf
	
	Procedure.i TranslateCanvasEventType(PBType)
		Select PBType
			Case #PB_EventType_LeftClick To #PB_EventType_RightDoubleClick
				ProcedureReturn #LeftClick + PBType - #PB_EventType_LeftClick
			Case #PB_EventType_Focus
				ProcedureReturn #Focus
			Case #PB_EventType_LostFocus		; not Focus + 1 on macOS (256 / 512)
				ProcedureReturn #LostFocus
			Case #PB_EventType_Resize
				ProcedureReturn #Resize
			Case #PB_EventType_MouseEnter To #PB_EventType_Input
				ProcedureReturn #MouseEnter + PBType - #PB_EventType_MouseEnter
		EndSelect
		ProcedureReturn -1
	EndProcedure
	
	Procedure SimulateGadgetEvent(Gadget, PBEventType, MouseX = 0, MouseY = 0, Param = 0)
		Protected Event.Event, *this.PB_Gadget = IsGadget(Gadget), *GadgetData.GadgetData
		
		If Not *this
			ProcedureReturn
		EndIf
		*GadgetData = *this\vt
		Event\EventType = TranslateCanvasEventType(PBEventType)
		If Event\EventType < 0 Or Not *GadgetData\Enabled Or Not *GadgetData\SupportedEvent[Event\EventType]
			ProcedureReturn
		EndIf
		Event\MouseX = MouseX
		Event\MouseY = MouseY
		Event\Param = Param
		*GadgetData\EventHandler(*GadgetData, Event)
	EndProcedure
	
	Procedure Default_EventHandle()
		Protected Event.Event, *this.PB_Gadget = IsGadget(EventGadget()), *GadgetData.GadgetData = *this\vt
		Protected PBType = EventType()
		
		CompilerIf #PB_Compiler_OS = #PB_OS_MacOS
			If *GadgetData = @NativeVT		; raised synchronously by Cocoa inside a native call, while *this\VT is swapped to OriginalVT
				ProcedureReturn
			EndIf
		CompilerEndIf
		
		If Not *GadgetData\Enabled
			ProcedureReturn
		EndIf
		
		Event\EventType = TranslateCanvasEventType(PBType)
		If Event\EventType < 0
			ProcedureReturn
		EndIf
		
		If Not *GadgetData\SupportedEvent[Event\EventType]
			ProcedureReturn
		EndIf
		
		; Payload, for the events that carry one
		Select Event\EventType
			Case #KeyDown, #RightButtonDown
				Event\Param = *GadgetData\OriginalVT\GetGadgetAttribute(*this, #PB_Canvas_Key)
			Case #Input
				Event\Param = *GadgetData\OriginalVT\GetGadgetAttribute(*this, #PB_Canvas_Input)
			Case #MouseWheel
				Event\Param = *GadgetData\OriginalVT\GetGadgetAttribute(*this, #PB_Canvas_WheelDelta)
		EndSelect
		
		; Mouse position, except for the events that have none
		Select Event\EventType
			Case #Focus, #LostFocus, #KeyDown, #KeyUp, #Input, #Resize
			Default
				CompilerIf #CanvasMouseInPixels
					Protected Scale.d = CanvasScale(*GadgetData\Gadget)
					Event\MouseX = *GadgetData\OriginalVT\GetGadgetAttribute(*this, #PB_Canvas_MouseX) / Scale
					Event\MouseY = *GadgetData\OriginalVT\GetGadgetAttribute(*this, #PB_Canvas_MouseY) / Scale
				CompilerElse
					Event\MouseX = *GadgetData\OriginalVT\GetGadgetAttribute(*this, #PB_Canvas_MouseX)
					Event\MouseY = *GadgetData\OriginalVT\GetGadgetAttribute(*this, #PB_Canvas_MouseY)
				CompilerEndIf
		EndSelect
		
		*GadgetData\EventHandler(*GadgetData, Event)
	EndProcedure
	
	Procedure Default_FreeGadget(*this.PB_Gadget)
		Protected *GadgetData.GadgetData = *this\vt
		
		DeleteMapElement(GadgetHandler(), Str(GadgetID(*GadgetData\Gadget)))
		RemoveGadgetTimers(*GadgetData)
		
		If *GadgetData\DefaultEventHandler
			UnbindGadgetEvent(*GadgetData\Gadget, *GadgetData\DefaultEventHandler)
		EndIf
		
		*this\vt = *GadgetData\OriginalVT
		FreeStructureX(*GadgetData\ThemeData)	; every constructor allocates the gadget's own theme copy
		FreeStructureX(*GadgetData)
		
		ProcedureReturn CallFunctionFast(*this\vt\FreeGadget, *this)
	EndProcedure
	
	Procedure Default_ResizeGadget(*This.PB_Gadget, x.l, y.l, Width.l, Height.l)
		Protected *GadgetData.GadgetData = *this\vt
		
		*this\VT = *GadgetData\OriginalVT
		ResizeGadget(*GadgetData\Gadget, x, y, Width, Height)
		*this\VT = *GadgetData
		
		With *GadgetData
			\Width = GadgetWidth(\Gadget)
			\Height = GadgetHeight(\Gadget)
			
			\TextBlock\Width = Max(\Width - \HMargin * 2, 0)	; the margins the constructor reserved: a toggle's switch, a checkbox's box, a combo's chevron
			\TextBlock\Height = Max(\Height - \VMargin * 2, 0)
			
			PrepareVectorTextBlock(@*GadgetData\TextBlock)
			RedrawObject()
		EndWith
	EndProcedure
	
	; Getters
	Procedure Default_GetFont(*this.PB_Gadget)
		Protected *GadgetData.GadgetData = *this\vt
		ProcedureReturn *GadgetData\TextBlock\FontID
	EndProcedure
	
	Procedure Default_GetColor(*This.PB_Gadget, ColorType.l)
		Protected *GadgetData.GadgetData = *this\vt, Result
		
		If FindMapElement(ThemeColorOffset(), Str(ColorType)) = 0
			ProcedureReturn #PB_Default
		EndIf
		
		Result = PeekL(*GadgetData\ThemeData + ThemeColorOffset())
		ProcedureReturn RGB(Red(Result), Green(Result), Blue(Result))
	EndProcedure
	
	Procedure Default_GetState(*This.PB_Gadget)
		Protected *GadgetData.GadgetData = *this\vt
		ProcedureReturn *GadgetData\State
	EndProcedure
	
	Procedure Default_GetRequiredSize(*This.PB_Gadget, *Width, *Height)
		Protected *GadgetData.GadgetData = *this\vt, Scale.d = 1
		
		CompilerIf #PB_Compiler_OS = #PB_OS_Windows		; PB unscales the answer as if it were in pixels, like a native gadget's
			Scale = CanvasScale(*GadgetData\Gadget)
		CompilerEndIf
		
		PokeW(*Width, Round((*GadgetData\TextBlock\RequiredWidth + *GadgetData\HMargin * 2) * Scale, #PB_Round_Up))
		PokeW(*Height, Round((*GadgetData\TextBlock\RequiredHeight + *GadgetData\VMargin * 2) * Scale, #PB_Round_Up))
	EndProcedure
	
	Procedure Default_GetAttribute(*This.PB_Gadget, Attribute)
		Protected *GadgetData.GadgetData = *this\vt, Result
		
		With *GadgetData
			Select Attribute
				Case #Attribute_CornerRadius
					Result = \ThemeData\CornerRadius
				Case #Attribute_Border
					Result = \Border
				Case #Attribute_TextScale
					Result = \TextBlock\FontScale
				Case #Attribute_CornerType
					Result = \CornerType
				Default
					If *GadgetData\OriginalVT\GetGadgetAttribute
						Result = *GadgetData\OriginalVT\GetGadgetAttribute(*This, Attribute)
					EndIf
			EndSelect
		EndWith
		
		ProcedureReturn Result
	EndProcedure
	
	Procedure.s Default_GetText(*this.PB_Gadget)
		Protected *GadgetData.GadgetData = *this\vt
		ProcedureReturn *GadgetData\TextBlock\OriginalText
	EndProcedure
	
	Procedure GetGadgetImage(Gadget)
		Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.GadgetData
		
		If *this
			*GadgetData = *this\vt
			ProcedureReturn *GadgetData\TextBlock\Image
		EndIf
	EndProcedure
	
	Procedure GetGadgetItemImage(Gadget, Position)
		Protected *this.PB_Gadget = IsGadget(Gadget)
		
		If *this\vt\GetGadgetItemImage
			ProcedureReturn CallFunctionFast(*this\vt\GetGadgetItemImage, *this, Position)
		EndIf
	EndProcedure
	
	Procedure GetAccessibilityMode()
		ProcedureReturn AccessibilityMode
	EndProcedure
	
	; Setters
	Procedure SetAccessibilityMode(State)
		AccessibilityMode = State
	EndProcedure
	
	Procedure SetGadgetImage(Gadget, ImageID)
		Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.GadgetData = *this\vt
		
		*GadgetData\TextBlock\Image = ImageID
		
		PrepareVectorTextBlock(@*GadgetData\TextBlock)
		RedrawObject()
	EndProcedure
	
	; The #SubClass_* enum lists GadgetVT's pointer fields in declaration order, so a slot's address is plain arithmetic off GadgetCallback - asserted right here, so enum or structure drift fails the build instead of patching the wrong slot.
	CompilerIf #PB_Compiler_OS = #PB_OS_Windows
		CompilerIf OffsetOf(GadgetVT\FreeGadget) <> OffsetOf(GadgetVT\GadgetCallback) + (#SubClass_FreeGadget - #SubClass_GadgetCallback) * SizeOf(Integer) Or OffsetOf(GadgetVT\GetGadgetAttribute) <> OffsetOf(GadgetVT\GadgetCallback) + (#SubClass_GetGadgetAttribute - #SubClass_GadgetCallback) * SizeOf(Integer) Or OffsetOf(GadgetVT\SetGadgetItemImage) <> OffsetOf(GadgetVT\GadgetCallback) + (#SubClass_SetGadgetItemImage - #SubClass_GadgetCallback) * SizeOf(Integer)
			CompilerError "The #SubClass_* enum no longer mirrors GadgetVT's field order - review SubClassFunction."
		CompilerEndIf
	CompilerEndIf
	
	Procedure SubClassFunction(Gadget, Function, *Address) ; Advanced functionality! Probably too much of a niche usage, move it to the private branch of UITK?
		Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.GadgetData, *Result, *Slot.Integer
		CompilerIf #PB_Compiler_OS = #PB_OS_Linux
			; TODO Linux: rewrite using the Linux GadgetVT field set (no GadgetCallback /
			; GadgetX/Y/W/H / SetActiveGadget / GetRequiredSize).
			ProcedureReturn 0
		CompilerElse
			CompilerIf #PB_Compiler_OS = #PB_OS_MacOS
				If *this = 0 Or FindMapElement(GadgetHandler(), Str(GadgetID(Gadget))) = 0	; every native gadget's shadow shares NativeVT
					ProcedureReturn 0
				EndIf
			CompilerEndIf
			*GadgetData = *this\vt
			Select Function
				Case #SubClass_EventHandler		; not a vtable slot - lives in our GadgetData
					*Result = *GadgetData\EventHandler
					If *Address : *GadgetData\EventHandler = *Address : EndIf
					
				Case #SubClass_GadgetCallback To #SubClass_SetGadgetItemImage
					*Slot = *this\vt + OffsetOf(GadgetVT\GadgetCallback) + (Function - #SubClass_GadgetCallback) * SizeOf(Integer)
					*Result = *Slot\i
					If *Address : *Slot\i = *Address : EndIf
					
				Case #SubClass_DropHandler		; sits past GetGadgetItemImage, which has no #SubClass entry
					*Result = *this\vt\DropHandler
					If *Address : *this\vt\DropHandler = *Address : EndIf
			EndSelect
			
			ProcedureReturn *Result
		CompilerEndIf
	EndProcedure
	
	Procedure Default_SetAttribute(*This.PB_Gadget, Attribute.l, Value)
		Protected *GadgetData.GadgetData = *this\vt
		
		With *GadgetData
			Select Attribute
				Case #Attribute_CornerRadius
					\ThemeData\CornerRadius = Value
				Case #Attribute_Border
					\Border = Value
				Case #Attribute_TextScale
					\TextBlock\FontScale = Value
					PrepareVectorTextBlock(@\TextBlock)
				Case #Attribute_CornerType
					\CornerType = Value
				Case #Attribute_TextVerticalAlignment
					\TextBlock\VAlign = Value
					PrepareVectorTextBlock(@\TextBlock)
				Case #Attribute_TextHorizontalAlignment
					\TextBlock\HAlign = Value
					PrepareVectorTextBlock(@\TextBlock)
				Default
					If *GadgetData\OriginalVT\SetGadgetAttribute
						*GadgetData\OriginalVT\SetGadgetAttribute(*This, Attribute, Value)
					EndIf
					ProcedureReturn #False
			EndSelect
		EndWith
		
		RedrawObject()
	EndProcedure
	
	Procedure Default_SetFont(*this.PB_Gadget, FontID)
		Protected *GadgetData.GadgetData = *this\vt
		*GadgetData\TextBlock\FontID = FontID
		PrepareVectorTextBlock(@*GadgetData\TextBlock)
		RedrawObject()
	EndProcedure
	
	Procedure Default_SetColor(*This.PB_Gadget, ColorType.l, Color)
		Protected *GadgetData.GadgetData = *this\vt, *Base.Theme
		
		If (Color & $FFFFFFFF) = $FFFFFFFF	; #PB_Default, as the vtable hands it over in 32 bits
			If FindMapElement(ThemeColorOffset(), Str(ColorType))
				*Base = *GadgetData\BaseTheme
				If *Base = 0
					*Base = *DefaultTheme
				EndIf
				PokeL(*GadgetData\ThemeData + ThemeColorOffset(), PeekL(*Base + ThemeColorOffset()))
				RedrawObject()
			EndIf
			ProcedureReturn
		EndIf
		
		Color = OpaqueColor(Color)
		
		If FindMapElement(ThemeColorOffset(), Str(ColorType))
			PokeL(*GadgetData\ThemeData + ThemeColorOffset(), Color)
		EndIf
		
		RedrawObject()
	EndProcedure
	
	Procedure Default_SetState(*This.PB_Gadget, State)
		Protected *GadgetData.GadgetData = *this\vt
		
		*GadgetData\State = State
		RedrawObject()
	EndProcedure
	
	Procedure Default_SetText(*this.PB_Gadget, *Text)
		Protected *GadgetData.GadgetData = *this\vt, Text.s = PeekGadgetText(*Text)
		*GadgetData\TextBlock\OriginalText = Text
		PrepareVectorTextBlock(@*GadgetData\TextBlock)
		RedrawObject()
	EndProcedure
	;}
	
	;{ Timer 
	Prototype TimerCallback(*Gadget.GadgetData, Timer)
	Structure TimerData
		*Callback.TimerCallback
		*Gadget.GadgetData
	EndStructure
	
	Global NewMap Timers.TimerData(), TimerWindow = OpenWindow(#PB_Any, 0, 0, 100, 100, "", #PB_Window_Invisible)
	
	Procedure Timer_Handler()
		Protected Timer = EventTimer()
		If FindMapElement(Timers(), Hex(Timer))
			Timers()\Callback(Timers()\Gadget, Timer)
		EndIf
	EndProcedure
	
	BindEvent(#PB_Event_Timer, @Timer_Handler(), TimerWindow)
	
	Procedure AddGadgetTimer(*Gadget.GadgetData, TimeOut, *Callback)
		Protected Timer
		
		Repeat ; can't use PB_Any with a timer, and a random ID must not collide with a live one
			Timer = Random(1048575, 1)
		Until FindMapElement(Timers(), Hex(Timer)) = 0
		AddWindowTimer(TimerWindow, Timer, TimeOut)
		
		AddMapElement(Timers(), Hex(Timer))
		Timers()\Callback = *Callback
		Timers()\Gadget = *Gadget
		
		ProcedureReturn Timer
	EndProcedure
	
	Procedure RemoveGadgetTimer(Timer)
		If Timer
			RemoveWindowTimer(TimerWindow, Timer)
			DeleteMapElement(Timers(), Hex(Timer))
		EndIf
	EndProcedure
	
	Procedure RemoveGadgetTimers(*Gadget)
		Protected NewList Stale.s()
		
		ForEach Timers()
			If Timers()\Gadget = *Gadget
				AddElement(Stale()) : Stale() = MapKey(Timers())
			EndIf
		Next
		
		ForEach Stale()
			RemoveWindowTimer(TimerWindow, Val("$" + Stale()))
			DeleteMapElement(Timers(), Stale())
		Next
	EndProcedure
	;}
	
	;{ Tooltip — one shared floating bubble, shown by any gadget that wants one
	; (the ToolBar's hover tips use it). Three properties keep it out of
	; trouble: NON-ACTIVATING (it never steals focus from the app window),
	; CLICK-THROUGH (no click can land on it), and TOPMOST (it clears the
	; caller's window without needing its ownership). Whoever shows it is
	; responsible for hiding it — on leave, press, or item change.
	Global TooltipWindow = -1
	Global TooltipCanvas
	
	Procedure HideTooltip()
		If TooltipWindow <> -1 And IsWindow(TooltipWindow)
			CompilerIf #PB_Compiler_OS = #PB_OS_Windows
				; Raw Win32 hide: PB's HideWindow re-activates the tooltip's owner (the hidden TimerWindow),
				; which deactivates - and therefore closes - any popup menu currently showing (Combo, ToolBar mode menu).
				ShowWindow_(WindowID(TooltipWindow), #SW_HIDE)
			CompilerElse
				HideWindow(TooltipWindow, #True)
			CompilerEndIf
		EndIf
	EndProcedure
	
	Procedure.i TooltipWindowID()
		If TooltipWindow = -1 Or Not IsWindow(TooltipWindow)
			ProcedureReturn 0
		EndIf
		If Not IsWindowVisible_(WindowID(TooltipWindow))
			ProcedureReturn 0
		EndIf
		ProcedureReturn WindowID(TooltipWindow)
	EndProcedure
	
	Procedure ShowTooltip(Text.s, X, Y, *ThemeData.Theme)
		Protected Width, Height, PreviousList
		
		If Text = ""
			HideTooltip()
			ProcedureReturn
		EndIf
		If TooltipWindow = -1	; Lazily built: piggy-backs the timer window like ADND
			CompilerIf #PB_Compiler_OS = #PB_OS_MacOS		; no owner: a Cocoa child window drags its parent on screen, here the hidden TimerWindow
				TooltipWindow = OpenWindow(#PB_Any, 0, 0, 10, 10, "", #PB_Window_BorderLess | #PB_Window_Invisible)
				CocoaMessage(0, WindowID(TooltipWindow), "setLevel:", 101)		; NSPopUpMenuWindowLevel: topmost
				CocoaMessage(0, WindowID(TooltipWindow), "setIgnoresMouseEvents:", #YES)	; click-through
			CompilerElse
				TooltipWindow = OpenWindow(#PB_Any, 0, 0, 10, 10, "", #PB_Window_BorderLess | #PB_Window_Invisible, WindowID(TimerWindow))
			CompilerEndIf
			CompilerIf #PB_Compiler_OS = #PB_OS_Windows
				SetWindowLongPtr_(WindowID(TooltipWindow), #GWL_EXSTYLE, GetWindowLongPtr_(WindowID(TooltipWindow), #GWL_EXSTYLE) | #WS_EX_NOACTIVATE | #WS_EX_TOOLWINDOW | #WS_EX_TRANSPARENT)
			CompilerEndIf
			PreviousList = UseGadgetList(WindowID(TooltipWindow))
			TooltipCanvas = CanvasGadget(#PB_Any, 0, 0, 10, 10)
			UseGadgetList(PreviousList)
		EndIf
		
		If StartCanvasVectorDrawing(TooltipCanvas)	; Measure first...
			VectorFont(DefaultFont)
			Width = VectorTextWidth(Text) + 16
			Height = VectorTextHeight(Text) + 8
			StopVectorDrawing()
		EndIf
		ExamineDesktops()	; ...keep it on screen...
		If X + Width > DesktopPointX(DesktopX(0) + DesktopWidth(0))
			X = DesktopPointX(DesktopX(0) + DesktopWidth(0)) - Width
		EndIf
		ResizeWindow(TooltipWindow, X, Y, Width, Height)
		ResizeGadget(TooltipCanvas, 0, 0, Width, Height)
		If StartCanvasVectorDrawing(TooltipCanvas)	; ...then draw
			VectorFont(DefaultFont)
			AddPathBox(0, 0, Width, Height)
			VectorSourceColor(*ThemeData\BackColor[#Cold])
			FillPath()
			AddPathBox(0.5, 0.5, Width - 1, Height - 1)
			VectorSourceColor(*ThemeData\LineColor[#Cold])
			StrokePath(1)
			VectorSourceColor(*ThemeData\TextColor[#Cold])
			MovePathCursor(8, 4)
			DrawVectorText(Text)
			StopVectorDrawing()
		EndIf
		HideWindow(TooltipWindow, #False, #PB_Window_NoActivate)
		CompilerIf #PB_Compiler_OS = #PB_OS_Windows
			SetWindowPos_(WindowID(TooltipWindow), #HWND_TOPMOST, 0, 0, 0, 0, #SWP_NOMOVE | #SWP_NOSIZE | #SWP_NOACTIVATE)
		CompilerEndIf
	EndProcedure
	;}
	
	;{ Window
	; the themed chrome is Win32 (subclassed wndproc + DWM); Linux and macOS open a native, WM-decorated window
	Procedure Window_PBFlags(Flags)
		ProcedureReturn (Bool(Flags & #Window_CloseButton) * #PB_Window_SystemMenu) |
		                (Bool(Flags & #Window_MaximizeButton) * #PB_Window_MaximizeGadget) |
		                (Bool(Flags & #Window_MinimizeButton) * #PB_Window_MinimizeGadget) |
		                (Bool(Flags & #Window_Sizable) * #PB_Window_SizeGadget) |
		                (Bool(Flags & #Window_Invisible) * #PB_Window_Invisible) |
		                (Bool(Flags & #Window_ScreenCentered) * #PB_Window_ScreenCentered)
	EndProcedure
	
	Procedure Window_NativeMenu(Window, Menu, Title.s)
		Protected *MenuData.FlatMenu = GetProp_(WindowID(Menu), "UITK_MenuData"), *SubData.FlatMenu, pbMenu
		
		If Not *MenuData : ProcedureReturn : EndIf
		
		pbMenu = GetProp_(WindowID(Window), "UITK_PBMenu")
		If pbMenu = 0
			pbMenu = CreateMenu(#PB_Any, WindowID(Window))
			SetProp_(WindowID(Window), "UITK_PBMenu", pbMenu)
		EndIf
		
		MenuTitle(Title)
		ForEach *MenuData\Item()
			If *MenuData\Item()\Type = #Separator
				MenuBar()
			ElseIf *MenuData\Item()\SubMenu And IsWindow(*MenuData\Item()\SubMenu)
				*SubData = GetProp_(WindowID(*MenuData\Item()\SubMenu), "UITK_MenuData")
				If *SubData
					OpenSubMenu(*MenuData\Item()\Text\OriginalText)
					ForEach *SubData\Item()
						If *SubData\Item()\Type = #Separator
							MenuBar()
						Else
							MenuItem(*SubData\Item()\ID, FlatMenu_NativeLabel(@*SubData\Item()))
						EndIf
					Next
					CloseSubMenu()
				EndIf
			Else
				MenuItem(*MenuData\Item()\ID, FlatMenu_NativeLabel(@*MenuData\Item()))
			EndIf
		Next
	EndProcedure
	
	CompilerIf #PB_Compiler_OS = #PB_OS_Windows
		#SizableBorder = 8
		#WindowButtonWidth = 45
		#Icon_ChromeMaximize = $E922			; Segoe MDL2 Assets : maximize glyph (window normal)
		#Icon_ChromeRestore  = $E923			; ...restore glyph (window maximized)
		#Icon_ChromeMinimize = $E921
		#Icon_ChromeClose    = $EF2C
		
		Structure ThemedWindow
			*Brush
			*OriginalProc
			
			Width.l
			Height.l
			MinWidth.l
			MinHeight.l
			MaxWidth.l
			MaxHeight.l
			
			Sizable.l
			
			ButtonClose.i
			ButtonMinimize.i
			ButtonMaximize.i
			
			Container.i
			
			Label.i
			LabelWidth.l
			LabelAlign.b
			
			MenuOffset.l
			List MenuList.i()
			
			Theme.Theme
		EndStructure
		
		Structure WindowSubclass
			*OriginalProc
		EndStructure
		
		Global DWMEnabled = -1
		Global DWMLibrary = 0
		
		Structure UITK_MARGINS
			cxLeftWidth.l
			cxRightWidth.l
			cyTopHeight.l
			cyBottomHeight.l
		EndStructure
		
		Procedure Window_Init()
			; Detect DWM and keep dwmapi.dll loaded for the lifetime of the program so per-window calls are cheap.
			DWMLibrary = OpenLibrary(#PB_Any, "dwmapi.dll")
			If DWMLibrary
				CallFunction(DWMLibrary, "DwmIsCompositionEnabled", @DWMEnabled)
			Else
				DWMEnabled = 0
			EndIf
		EndProcedure
		
		Procedure ExtendFrameIntoClient(WindowID)
			; Tells DWM "this is a custom-chrome window" so Snap/Shadow/animations stay alive after we hide the system title bar via WM_NCCALCSIZE. A 1px top margin is the standard incantation used by Windows Terminal, Firefox, modern Win apps.
			; Note: this extended top row is composited by DWM and shows its frame line wherever a gadget paints it (GDI leaves that row alpha 0). That's why every title-bar gadget below is created at y = 1, not 0 — the top row stays pure background, so no line appears.
			Protected Margins.UITK_MARGINS
			Margins\cyTopHeight = 1
			If DWMLibrary
				CallFunction(DWMLibrary, "DwmExtendFrameIntoClientArea", WindowID, @Margins)
			EndIf
		EndProcedure
		
		Procedure Window_TitleBrush(*WindowData.ThemedWindow)
			Protected Image = CreateImage(#PB_Any, 8, 8, 32, SetAlpha(*WindowData\Theme\WindowTitle, 255))	; Removing SetAlpha makes LightTheme goes derp. Can anybody explain?
			
			*WindowData\Brush = CreatePatternBrush_(ImageID(Image))
			FreeImage(Image)
		EndProcedure
		
		Procedure Window_LayoutTitle(*WindowData.ThemedWindow, Measure)	; Icon · Title · Menus; with menus the title is pinned left
			Protected OffsetX, X
			
			With *WindowData
				If \Label = 0	; a WM_SIZE can arrive before the bar is built
					ProcedureReturn
				EndIf
				
				If Measure
					\LabelWidth = GadgetWidth(\Label, #PB_Gadget_RequiredSize)
				EndIf
				OffsetX = (Bool(\ButtonClose) + Bool(\ButtonMaximize) + Bool(\ButtonMinimize)) * #WindowButtonWidth
				
				If ListSize(\MenuList()) Or \LabelAlign = #HAlignLeft
					X = #SizableBorder
				ElseIf \LabelAlign = #HAlignRight
					X = \Width - OffsetX - \LabelWidth - #SizableBorder
				Else
					X = (\Width - \LabelWidth) * 0.5
				EndIf
				If X <> GadgetX(\Label) Or \LabelWidth <> GadgetWidth(\Label)	; WM_SIZE runs this every frame of a drag
					ResizeGadget(\Label, X, #PB_Ignore, \LabelWidth, #PB_Ignore)
				EndIf
				
				\MenuOffset = #SizableBorder + \LabelWidth + #SizableBorder
				ForEach \MenuList()
					If GadgetX(\MenuList()) <> \MenuOffset
						ResizeGadget(\MenuList(), \MenuOffset, #PB_Ignore, #PB_Ignore, #PB_Ignore)
					EndIf
					\MenuOffset + GadgetWidth(\MenuList())
				Next
			EndWith
		EndProcedure
		
		Procedure Window_CaptionButton(*WindowData.ThemedWindow, X, Glyph.s, Flags, *Handler)
			Protected Button = Button(#PB_Any, X, 1, #WindowButtonWidth, #WindowBarHeight - 1, Glyph, Flags & #DarkMode)
			
			SetGadgetAttribute(Button, #Attribute_CornerRadius, 0)
			SetGadgetFont(Button, IconFont)
			SetGadgetColor(Button, #Color_Back_Cold, *WindowData\Theme\WindowTitle)
			BindGadgetEvent(Button, *Handler, #PB_EventType_Change)
			
			ProcedureReturn Button
		EndProcedure
		
		Procedure CloseButton_Handler()
			PostEvent(#PB_Event_CloseWindow, EventWindow(), 0)
		EndProcedure
		
		Procedure MaximizeButton_Handler()
			Protected hWnd = WindowID(EventWindow())
			If IsZoomed_(hWnd)
				ShowWindow_(hWnd, #SW_RESTORE)
			Else
				ShowWindow_(hWnd, #SW_MAXIMIZE)
			EndIf
		EndProcedure
		
		Procedure MinimizeButton_Handler()
			ShowWindow_(WindowID(EventWindow()), #SW_MINIMIZE)
		EndProcedure
		
		Procedure Window_Handler(hWnd, Msg, wParam, lParam)
			Protected *WindowData.ThemedWindow = GetProp_(hWnd, "UITK_WindowData"), OffsetX, OriginalProc
			
			Select Msg
				Case #WM_GETMINMAXINFO ;{
					Protected *mmi.MINMAXINFO = lParam
					Protected hMon = MonitorFromWindow_(hWnd, #MONITOR_DEFAULTTONEAREST)
					Protected mie.MONITORINFOEX\cbSize = SizeOf(mie)
					GetMonitorInfo_(hMon, mie)
					If *WindowData\Sizable = 0 ; a sizable window keeps Windows' own maximise
						*mmi\ptMaxPosition\x = Abs(mie\rcWork\left - mie\rcMonitor\left)
						*mmi\ptMaxPosition\y = Abs(mie\rcWork\top - mie\rcMonitor\top)
						*mmi\ptMaxSize\x = Abs(mie\rcWork\right - mie\rcWork\left)
						*mmi\ptMaxSize\y = Abs(mie\rcWork\bottom - mie\rcWork\top) - 1
					EndIf
					Protected Scale.d = WindowScale(hWnd)	; bounds are in points, MINMAXINFO in pixels
					If *WindowData\MaxWidth > 0 : *mmi\ptMaxSize\x = *WindowData\MaxWidth * Scale : EndIf
					If *WindowData\MaxHeight > 0 : *mmi\ptMaxSize\y = *WindowData\MaxHeight * Scale : EndIf
					
					*mmi\ptMinTrackSize\x = *WindowData\MinWidth * Scale
					*mmi\ptMinTrackSize\y = *WindowData\MinHeight * Scale
					If *mmi\ptMinTrackSize\x > Abs(mie\rcWork\right - mie\rcWork\left) : *mmi\ptMinTrackSize\x = Abs(mie\rcWork\right - mie\rcWork\left) : EndIf ; DefWindowProc would otherwise leave the edge under the taskbar
					If *mmi\ptMinTrackSize\y > Abs(mie\rcWork\bottom - mie\rcWork\top) : *mmi\ptMinTrackSize\y = Abs(mie\rcWork\bottom - mie\rcWork\top) : EndIf
					If *WindowData\MaxWidth > 0 And *mmi\ptMinTrackSize\x > *WindowData\MaxWidth * Scale : *mmi\ptMinTrackSize\x = *WindowData\MaxWidth * Scale : EndIf
					If *WindowData\MaxHeight > 0 And *mmi\ptMinTrackSize\y > *WindowData\MaxHeight * Scale : *mmi\ptMinTrackSize\y = *WindowData\MaxHeight * Scale : EndIf
					ProcedureReturn 0
					;}
				Case #WM_NCCALCSIZE ;{
					If wParam
						If *WindowData\Sizable ; keep the invisible left/right/bottom frame, take only the caption
							Protected *Proposed.RECT = lParam, ProposedTop = *Proposed\top, ProposedBottom = *Proposed\bottom
							CallWindowProc_(*WindowData\OriginalProc, hWnd, Msg, wParam, lParam)
							If IsZoomed_(hWnd)
								*Proposed\top = ProposedTop + (ProposedBottom - *Proposed\bottom) ; maximised, the frame hangs off-screen: keep a frame's worth so the title bar isn't clipped
							Else
								*Proposed\top = ProposedTop
							EndIf
						EndIf
						ProcedureReturn 0
					EndIf
					;}
				Case #WM_NCHITTEST ;{
					Protected ptX = lParam & $FFFF
					Protected ptY = (lParam >> 16) & $FFFF
					
					If ptX & $8000 : ptX | $FFFF0000 : EndIf
					If ptY & $8000 : ptY | $FFFF0000 : EndIf
					Protected cRect.RECT
					GetClientRect_(hWnd, @cRect)
					MapWindowPoints_(hWnd, 0, @cRect, 2)
					Protected x = (ptX - cRect\left) / WindowScale(hWnd)	; in points, like the border and bar constants
					Protected y = (ptY - cRect\top) / WindowScale(hWnd)
					Protected w = (cRect\right - cRect\left) / WindowScale(hWnd)
					
					If *WindowData\Sizable And IsZoomed_(hWnd) = 0
						If x < 0 Or x >= w Or ptY >= cRect\bottom ; the frame is Windows'
							ProcedureReturn CallWindowProc_(*WindowData\OriginalProc, hWnd, Msg, wParam, lParam)
						EndIf
						If y < #SizableBorder
							If x < #SizableBorder  : ProcedureReturn #HTTOPLEFT  : EndIf
							If x >= w - #SizableBorder : ProcedureReturn #HTTOPRIGHT : EndIf
							ProcedureReturn #HTTOP
						EndIf
					EndIf
					
					If y < #WindowBarHeight
						ProcedureReturn #HTCAPTION
					EndIf
					
					ProcedureReturn #HTCLIENT
					;}
				Case #WM_CTLCOLORSTATIC, #WM_CTLCOLORBTN ;{
					SetBkMode_(wParam, #TRANSPARENT)
					ProcedureReturn *WindowData\Brush
					;}
				Case #WM_SIZE ;{
					*WindowData\Width = (lParam & $FFFF) / WindowScale(hWnd)	; WM_SIZE is in pixels, gadgets are placed in points
					*WindowData\Height = ((lParam >> 16) & $FFFF) / WindowScale(hWnd)
					
					If *WindowData\ButtonClose
						OffsetX + #WindowButtonWidth
						ResizeGadget(*WindowData\ButtonClose, *WindowData\Width - OffsetX, #PB_Ignore, #PB_Ignore, #PB_Ignore)
					EndIf
					
					If *WindowData\ButtonMaximize
						OffsetX + #WindowButtonWidth
						ResizeGadget(*WindowData\ButtonMaximize, *WindowData\Width - OffsetX, #PB_Ignore, #PB_Ignore, #PB_Ignore)
						; Reflect maximised/restored state. WM_SIZE fires for every maximise path (button, title-bar
						; double-click, Win+arrow, OS), so this one spot keeps the glyph right. Guarded so a plain
						; resize-drag doesn't redraw the button on every frame.
						Protected MaxGlyph.s = Chr(#Icon_ChromeMaximize)
						If IsZoomed_(hWnd) : MaxGlyph = Chr(#Icon_ChromeRestore) : EndIf
						If GetGadgetText(*WindowData\ButtonMaximize) <> MaxGlyph
							SetGadgetText(*WindowData\ButtonMaximize, MaxGlyph)
						EndIf
					EndIf
					
					If *WindowData\ButtonMinimize
						OffsetX + #WindowButtonWidth
						ResizeGadget(*WindowData\ButtonMinimize, *WindowData\Width - OffsetX, #PB_Ignore, #PB_Ignore, #PB_Ignore)
					EndIf
					
					Window_LayoutTitle(*WindowData, #False)
					
					SetWindowPosPoints(GadgetID(*WindowData\Container), 0, 0, 0, *WindowData\Width, *WindowData\Height - #WindowBarHeight, #SWP_NOMOVE | #SWP_NOZORDER)
					;}
				Case #WM_NCACTIVATE ;{
					ProcedureReturn 1
					;}
				Case #WM_NCDESTROY ;{
					SetWindowLongPtr_(hWnd, #GWL_WNDPROC, *WindowData\OriginalProc)
					OriginalProc = *WindowData\OriginalProc
					DeleteObject_(*WindowData\Brush)	; the title-bar pattern brush (WindowSetColor already deletes replaced ones)
					FreeStructureX(*WindowData)
					
					ProcedureReturn CallWindowProc_(OriginalProc, hWnd, Msg, wParam, lParam)
					;}
			EndSelect
			
			ProcedureReturn CallWindowProc_(*WindowData\OriginalProc, hWnd, Msg, wParam, lParam)
		EndProcedure
		
		
		; - SHORTCUT BUBBLING: window shortcuts work from ANY focused gadget. An
		;   unmodified letter the child doesn't claim is forwarded to its
		;   top-level window, whose callback treats it like a viewport keypress.
		;   "Claimed" = the "UITK_KeepKeys" prop: standalone String gadgets set
		;   it for life, hosts of an inline edit (VerticalList/LayerList/
		;   PropertyBox/... meta Strings) set it while \Editing - so typing a
		;   name never triggers shortcuts. Ctrl'd letters are left alone: they
		;   belong to the accelerator table (which eats them pre-dispatch
		;   anyway). The child still processes the key afterwards - no UITK
		;   gadget acts on bare letters outside an edit.
		Procedure ContainerChild_Handler(hWnd, Msg, wParam, lParam)
			Protected OriginalProc = GetProp_(hWnd, "UITK_ChildProc")
			
			If Msg = #WM_KEYDOWN And wParam >= 'A' And wParam <= 'Z'
				If GetProp_(hWnd, "UITK_KeepKeys") = 0 And (GetKeyState_(#VK_CONTROL) & $8000) = 0
					SendMessage_(GetAncestor_(hWnd, #GA_ROOT), #WM_KEYDOWN, wParam, lParam)
				EndIf
			ElseIf Msg = #WM_NCDESTROY
				SetWindowLongPtr_(hWnd, #GWL_WNDPROC, OriginalProc)
				RemoveProp_(hWnd, "UITK_ChildProc")
			EndIf
			
			ProcedureReturn CallWindowProc_(OriginalProc, hWnd, Msg, wParam, lParam)
		EndProcedure
		
		Procedure WindowContainer_Handler(hWnd, Msg, wParam, lParam)
			Protected *ContainerData.WindowSubclass = GetProp_(hWnd, "UITK_ContainerData")
			
			If Msg = #WM_NCDESTROY
				Protected OriginalProc = *ContainerData\OriginalProc
				SetWindowLongPtr_(hWnd, #GWL_WNDPROC, OriginalProc)
				RemoveProp_(hWnd, "UITK_ContainerData")
				FreeStructureX(*ContainerData)
				ProcedureReturn CallWindowProc_(OriginalProc, hWnd, Msg, wParam, lParam)
			ElseIf Msg = #WM_PARENTNOTIFY And (wParam & $FFFF) = #WM_CREATE
				; A new child (gadget, nested child, the 3D screen host - creation
				; notifications bubble up from any depth): give it the child subclass
				If IsWindow_(lParam) And GetProp_(lParam, "UITK_ChildProc") = 0
					SetProp_(lParam, "UITK_ChildProc", SetWindowLongPtr_(lParam, #GWL_WNDPROC, @ContainerChild_Handler()))
				EndIf
			EndIf
			
			ProcedureReturn CallWindowProc_(*ContainerData\OriginalProc, hWnd, Msg, wParam, lParam)
		EndProcedure
		
		Procedure WindowBar_Handler(hWnd, Msg, wParam, lParam)
			Protected *WindowBarData.WindowSubclass = GetProp_(hWnd, "UITK_WindowBarData")
			; The Label that paints the title text covers most of the title-bar strip.
			; Returning HTTRANSPARENT lets the parent's WM_NCHITTEST claim this area as HTCAPTION, so DWM handles drag, double-click maximize, snap, and Aero Shake.
			; The min/max/close buttons are separate child gadgets. They keep their own HTCLIENT hit-test and continue to receive normal clicks.
			If Msg = #WM_NCHITTEST
				ProcedureReturn #HTTRANSPARENT
			ElseIf Msg = #WM_NCDESTROY
				Protected OriginalProc = *WindowBarData\OriginalProc
				SetWindowLongPtr_(hWnd, #GWL_WNDPROC, OriginalProc)
				RemoveProp_(hWnd, "UITK_WindowBarData")
				FreeStructureX(*WindowBarData)
				ProcedureReturn CallWindowProc_(OriginalProc, hWnd, Msg, wParam, lParam)
			EndIf
			
			ProcedureReturn CallWindowProc_(*WindowBarData\OriginalProc, hWnd, Msg, wParam, lParam)
		EndProcedure
		
		Procedure Window(Window, X, Y, InnerWidth, InnerHeight, Title.s, Flags.i = #Default, Parent = #Null)
			Protected Result, *WindowData.ThemedWindow, *WindowBarData.WindowSubclass, *ContainerData.WindowSubclass, WindowID, OffsetX
			
			If DWMEnabled = - 1
				Window_Init()
			EndIf
			
			If AccessibilityMode Or DWMEnabled = #False Or (Flags & #PB_Window_BorderLess)
				Result = OpenWindow(Window, X, Y, InnerWidth, InnerHeight, Title, Window_PBFlags(Flags), Parent)
			Else
				AllocateStructureX(*WindowData, ThemedWindow)
				*WindowData\Sizable = Bool(Flags & #Window_Sizable)
				
				If *WindowData\Sizable
					Result = OpenWindow(Window, X, Y, InnerWidth, InnerHeight, Title, (#WS_OVERLAPPEDWINDOW&~#WS_SYSMENU) | #PB_Window_Invisible | (Bool(Flags & #Window_ScreenCentered) * #PB_Window_ScreenCentered), Parent)
				Else
					InnerHeight + #WindowBarHeight
					Result = OpenWindow(Window, X, Y, InnerWidth, InnerHeight, Title, #PB_Window_BorderLess | #PB_Window_Invisible | (Bool(Flags & #Window_ScreenCentered) * #PB_Window_ScreenCentered), Parent)
				EndIf
				
				If Window = #PB_Any
					Window = Result
				EndIf
				
				WindowID = WindowID(Window)
				
				If Flags & #DarkMode
					CopyStructure(@DarkTheme, *WindowData\Theme, Theme)
				ElseIf Flags & #LightMode
					CopyStructure(@LightTheme, *WindowData\Theme, Theme)
				Else
					CopyStructure(*DefaultTheme, *WindowData\Theme, Theme)
				EndIf
				
				Window_TitleBrush(*WindowData)
				*WindowData\Width = WindowWidth(Window)
				*WindowData\Height = WindowHeight(Window)
				
				SetClassLongPtr_(WindowID, #GCL_HBRBACKGROUND, *WindowData\Brush)
				
				SetProp_(WindowID, "UITK_WindowData", *WindowData)
				
				*WindowData\OriginalProc = SetWindowLongPtr_(WindowID, #GWL_WNDPROC, @Window_Handler())
				
				ExtendFrameIntoClient(WindowID)
				
				If Flags & #Window_CloseButton
					OffsetX + #WindowButtonWidth
					*WindowData\ButtonClose = Window_CaptionButton(*WindowData, *WindowData\Width - OffsetX, Chr(#Icon_ChromeClose), Flags, @CloseButton_Handler())
					SetGadgetColor(*WindowData\ButtonClose, #Color_Back_Warm, SetAlpha($2311E8, 255))
					SetGadgetColor(*WindowData\ButtonClose, #Color_Back_Hot, SetAlpha($7A70F1, 255))
					
					SetGadgetColor(*WindowData\ButtonClose, #Color_Text_Warm, #OpaqueWhite)
					SetGadgetColor(*WindowData\ButtonClose, #Color_Text_Hot, #OpaqueWhite)
				EndIf
				
				If Flags & #Window_MaximizeButton
					OffsetX + #WindowButtonWidth
					*WindowData\ButtonMaximize = Window_CaptionButton(*WindowData, *WindowData\Width - OffsetX, Chr(#Icon_ChromeMaximize), Flags, @MaximizeButton_Handler())
				EndIf
				
				If Flags & #Window_MinimizeButton
					OffsetX + #WindowButtonWidth
					*WindowData\ButtonMinimize = Window_CaptionButton(*WindowData, *WindowData\Width - OffsetX, Chr(#Icon_ChromeMinimize), Flags, @MinimizeButton_Handler())
				EndIf
				
				*WindowData\Label = Label(#PB_Any, #SizableBorder, 1, *WindowData\Width - OffsetX, #WindowBarHeight , Title, (Flags & #DarkMode) | #HAlignLeft | #VAlignCenter)
				SetGadgetColor(*WindowData\Label, #Color_Parent, *WindowData\Theme\WindowTitle)
				
				If Flags & #HAlignRight
					*WindowData\LabelAlign = #HAlignRight
				ElseIf Flags & #HAlignCenter
					*WindowData\LabelAlign = #HAlignCenter
				Else
					*WindowData\LabelAlign = #HAlignLeft
				EndIf
				Window_LayoutTitle(*WindowData, #True)
				
				AllocateStructureX(*WindowBarData, WindowSubclass)
				SetProp_(GadgetID(*WindowData\Label), "UITK_WindowBarData", *WindowBarData)
				*WindowBarData\OriginalProc = SetWindowLongPtr_(GadgetID(*WindowData\Label), #GWL_WNDPROC, @WindowBar_Handler())
				
				*WindowData\Container = ContainerGadget(#PB_Any, 0, #WindowBarHeight, *WindowData\Width, *WindowData\Height - #WindowBarHeight, #PB_Container_BorderLess)
				AllocateStructureX(*ContainerData, WindowSubclass)
				SetProp_(GadgetID(*WindowData\Container), "UITK_ContainerData", *ContainerData)
				*ContainerData\OriginalProc = SetWindowLongPtr_(GadgetID(*WindowData\Container), #GWL_WNDPROC, @WindowContainer_Handler())
				SetGadgetColor(*WindowData\Container, #PB_Gadget_BackColor, RGB(Red(*WindowData\Theme\WindowColor), Green(*WindowData\Theme\WindowColor), Blue(*WindowData\Theme\WindowColor)))
				
				SetWindowPos_(WindowID, 0, 0, 0, 0, 0, #SWP_NOSIZE|#SWP_NOMOVE|#SWP_FRAMECHANGED)
				
				HideWindow(Window, Bool(Flags & #Window_Invisible))
			EndIf
			
			ProcedureReturn Result
		EndProcedure
		
		Procedure Handler_MenuButton()
			Protected Button = EventGadget()
			ShowFlatMenu(GetGadgetData(Button), GadgetX(Button, #PB_Gadget_ScreenCoordinate) - 1, GadgetY(Button, #PB_Gadget_ScreenCoordinate) + GadgetHeight(Button))
		EndProcedure
		
		Procedure AddWindowMenu(Window, Menu, Title.s)
			Protected *WindowData.ThemedWindow = GetProp_(WindowID(Window), "UITK_WindowData")
			Protected *MenuData.FlatMenu = GetProp_(WindowID(Menu), "UITK_MenuData")
			Protected WindowGadgetList
			
			If *WindowData = 0
				Window_NativeMenu(Window, Menu, Title)
				ProcedureReturn
			EndIf
			
			With *WindowData
				AddElement(\MenuList())
				If UseGadgetList(0) = WindowID(Window)
					CloseGadgetList()
				Else
					WindowGadgetList = UseGadgetList(WindowID(Window))
				EndIf
				
				UseGadgetList(WindowID(Window))
				
				\MenuList() = Button(#PB_Any, 0, 1, 100, #WindowBarHeight - 1, Title, #Button_Toggle)
				SetGadgetAttribute(\MenuList(), #Attribute_CornerRadius, 0)
				SetGadgetColor(\MenuList(), #Color_Back_Cold, \Theme\WindowTitle)
				SetGadgetColor(\MenuList(), #Color_Back_Warm, \Theme\ShadeColor[#Warm])
				SetGadgetColor(\MenuList(), #Color_Back_Hot, \Theme\ShadeColor[#Cold])
				ResizeGadget(\MenuList(), #PB_Ignore, #PB_Ignore, GadgetWidth(\MenuList(), #PB_Gadget_RequiredSize) + 2 * #SizableBorder, #PB_Ignore)
				Window_LayoutTitle(*WindowData, #False)
				
				BindGadgetEvent(\MenuList(), @Handler_MenuButton(), #PB_EventType_Change)
				SetGadgetData(*MenuData\Canvas, \MenuList())
				SetGadgetData(\MenuList(), Menu)
				*MenuData\Border = 1
				ResizeGadget(*MenuData\Canvas, #PB_Ignore, 0, #PB_Ignore, #PB_Ignore)
				ResizeWindow(*MenuData\Window, #PB_Ignore, #PB_Ignore, *MenuData\Width + 2, *MenuData\Height + *MenuData\Border)
				
				
				If WindowGadgetList
					UseGadgetList(WindowGadgetList)
					; UseGadgetList hands back the previous list's OS handle, not a PB window number
					*WindowData.ThemedWindow = GetProp_(WindowGadgetList, "UITK_WindowData")
					If *WindowData
						OpenGadgetList(\Container)
					EndIf
				Else
					OpenGadgetList(\Container)
				EndIf
				
			EndWith
		EndProcedure
		
		Procedure OpenWindowGadgetList(Window)
			Protected *WindowData.ThemedWindow = GetProp_(WindowID(Window), "UITK_WindowData")
			
			If *WindowData = 0
				ProcedureReturn UseGadgetList(WindowID(Window))
			EndIf
			
			OpenGadgetList(*WindowData\Container)
		EndProcedure
		
		; Setters
		
		Procedure SetWindowLabel(Window, Text.s)
			Protected *WindowData.ThemedWindow = GetProp_(WindowID(Window), "UITK_WindowData")
			
			SetWindowTitle(Window, Text)	; Taskbar / Alt-Tab caption (and the whole
			If *WindowData = 0				; job, on the plain-window fallback)
				ProcedureReturn
			EndIf
			SetGadgetText(*WindowData\Label, Text)
			Window_LayoutTitle(*WindowData, #True)
		EndProcedure
		
		Procedure SetWindowBounds(Window, MinWidth, MinHeight, MaxWidth, MaxHeight)
			Protected *WindowData.ThemedWindow
			
			*WindowData = GetProp_(WindowID(Window), "UITK_WindowData")
			
			If *WindowData = 0
				WindowBounds(Window, MinWidth, MinHeight, MaxWidth, MaxHeight)
				ProcedureReturn
			EndIf
			
			*WindowData\MinHeight = MinHeight
			*WindowData\MinWidth = MinWidth
			*WindowData\MaxWidth = MaxWidth
			*WindowData\MaxHeight = MaxHeight
		EndProcedure
		
		Procedure SetWindowIcon(Window, ImageID)
			Protected *WindowData.ThemedWindow
			
			*WindowData = GetProp_(WindowID(Window), "UITK_WindowData")
			If *WindowData = 0
				ProcedureReturn
			EndIf
			
			SetGadgetImage(*WindowData\Label, ImageID)
			Window_LayoutTitle(*WindowData, #True)
		EndProcedure
		
		Procedure WindowSetColor(Window, ColorType, Color)
			Protected *WindowData.ThemedWindow = GetProp_(WindowID(Window), "UITK_WindowData"), *OldBrush
			
			If *WindowData = 0
				If ColorType = #Color_Parent
					SetWindowColor(Window, RGB(Red(Color), Green(Color), Blue(Color)))
				EndIf
				ProcedureReturn
			EndIf
			
			Color = OpaqueColor(Color)
			
			If FindMapElement(ThemeColorOffset(), Str(ColorType))
				PokeL(@*WindowData\Theme + ThemeColorOffset(), Color)
			EndIf
			
			Select ColorType
				Case #Color_Parent			; the client container paints the new background itself
					SetGadgetColor(*WindowData\Container, #PB_Gadget_BackColor, RGB(Red(Color), Green(Color), Blue(Color)))
					
				Case #Color_WindowBorder	; rebuild the title-bar brush and recolour the bar's gadgets
					*OldBrush = *WindowData\Brush
					Window_TitleBrush(*WindowData)
					SetClassLongPtr_(WindowID(Window), #GCL_HBRBACKGROUND, *WindowData\Brush)
					DeleteObject_(*OldBrush)
					SetGadgetColor(*WindowData\Label, #Color_Parent, *WindowData\Theme\WindowTitle)
					
					If *WindowData\ButtonMinimize
						SetGadgetColor(*WindowData\ButtonMinimize, #Color_Back_Cold, *WindowData\Theme\WindowTitle)
					EndIf
					If *WindowData\ButtonMaximize
						SetGadgetColor(*WindowData\ButtonMaximize, #Color_Back_Cold, *WindowData\Theme\WindowTitle)
					EndIf
					If *WindowData\ButtonClose
						SetGadgetColor(*WindowData\ButtonClose, #Color_Back_Cold, *WindowData\Theme\WindowTitle)
					EndIf
			EndSelect
		EndProcedure
		
		; Getters
		Procedure GetWindowContainer(Window)
			Protected *WindowData.ThemedWindow = GetProp_(WindowID(Window), "UITK_WindowData")
			
			If *WindowData
				ProcedureReturn *WindowData\Container
			EndIf
			ProcedureReturn -1
		EndProcedure
		
		Procedure.i GetWindowMenuButton(Window, Index)
			Protected *WindowData.ThemedWindow = GetProp_(WindowID(Window), "UITK_WindowData")
			
			If *WindowData And SelectElement(*WindowData\MenuList(), Index)
				ProcedureReturn *WindowData\MenuList()
			EndIf
			ProcedureReturn -1
		EndProcedure
		
		Procedure GetWindowIcon(Window)
			Protected *WindowData.ThemedWindow
			
			*WindowData = GetProp_(WindowID(Window), "UITK_WindowData")
			If *WindowData = 0
				ProcedureReturn 0
			EndIf
			ProcedureReturn GetGadgetImage(*WindowData\Label)
		EndProcedure
		
		Procedure WindowGetColor(Window, ColorType)
			Protected *WindowData.ThemedWindow = GetProp_(WindowID(Window), "UITK_WindowData"), Result
			
			If *WindowData = 0
				If ColorType = #Color_Parent
					ProcedureReturn GetWindowColor(Window)
				EndIf
				ProcedureReturn 0
			EndIf
			
			If FindMapElement(ThemeColorOffset(), Str(ColorType))
				Result = PeekL(@*WindowData\Theme + ThemeColorOffset())
			EndIf
			
			ProcedureReturn RGB(Red(Result), Green(Result), Blue(Result))
		EndProcedure
	CompilerElse
		; ============================================================
		; Linux native window — Phase 4 (final architecture)
		; ============================================================
		; Wayland made the Phase-4a custom-titlebar approach untenable: Mutter
		; silently refuses gtk_window_maximize / begin_resize_drag on borderless
		; windows, and fighting the compositor accumulated more code than it was
		; worth. On Linux we let PB open a fully WM-managed window with its native
		; chrome (title bar, borders, all owned by Mutter / KWin / etc.). The look
		; loses the UITK dark theme on the title bar — but everything else just
		; works: snap, resize, max/min/close buttons, Win+arrow, position tracking.
		; GIMP / Inkscape / etc. take the same per-platform-divergence approach.
		
		Procedure GetWindowContainer(Window) : ProcedureReturn -1 : EndProcedure
		Procedure.i GetWindowMenuButton(Window, Index) : ProcedureReturn -1 : EndProcedure
		Procedure SetWindowLabel(Window, Text.s) : SetWindowTitle(Window, Text) : EndProcedure
		
		Procedure Window(Window, X, Y, InnerWidth, InnerHeight, Title.s, Flags.i = #Default, Parent = #Null)
			Protected Result = OpenWindow(Window, X, Y, InnerWidth, InnerHeight, Title, Window_PBFlags(Flags), Parent)
			If Window = #PB_Any : Window = Result : EndIf
			
			; Allocate a ThemedWindow so UITK gadgets created inside this window pick
			; up the right palette via the standard GetProp_("UITK_WindowData") path
			; (per-gadget theme-inheritance is unchanged from Windows). Also set the
			; PB window background color to match — without it, GTK's default (light)
			; background shows through and clashes with DarkMode gadgets.
			;
			; SetOwnedProp_ registers the allocation with UITK_PropOwned so the
			; destroy hook FreeStructure's it when the window goes away — no leak.
			Protected *WindowData.ThemedWindow
			AllocateStructureX(*WindowData, ThemedWindow)
			If Flags & #DarkMode
				CopyStructure(@DarkTheme, @*WindowData\Theme, Theme)
			ElseIf Flags & #LightMode
				CopyStructure(@LightTheme, @*WindowData\Theme, Theme)
			Else
				CopyStructure(*DefaultTheme, @*WindowData\Theme, Theme)
			EndIf
			SetOwnedProp_(WindowID(Window), "UITK_WindowData", *WindowData)
			SetWindowColor(Window, RGB(Red(*WindowData\Theme\WindowColor), Green(*WindowData\Theme\WindowColor), Blue(*WindowData\Theme\WindowColor)))
			
			ProcedureReturn Result
		EndProcedure
		
		Procedure OpenWindowGadgetList(Window)
			; Linux native windows have no Container under the chrome — gadgets go
			; into the window's own gadget list. Forward to PB's gadget-list machinery
			; via UseGadgetList (calling PB's OpenWindowGadgetList from inside a same-
			; named procedure would recurse).
			ProcedureReturn UseGadgetList(WindowID(Window))
		EndProcedure
		
		Procedure SetWindowBounds(Window, MinWidth, MinHeight, MaxWidth, MaxHeight)
			WindowBounds(Window, MinWidth, MinHeight, MaxWidth, MaxHeight)
		EndProcedure
		
		Procedure SetWindowIcon(Window, ImageID)
			; Most Linux DEs derive the window icon from a .desktop entry, not from a
			; runtime call. Leave as a no-op for now; can wire gdk_window_set_icon
			; later if a use case appears.
		EndProcedure
		
		Procedure GetWindowIcon(Window)                    : ProcedureReturn 0 : EndProcedure
		Procedure WindowSetColor(Window, ColorType, Color)
			Protected *WindowData.ThemedWindow = GetProp_(WindowID(Window), "UITK_WindowData")
			
			If *WindowData And FindMapElement(ThemeColorOffset(), Str(ColorType))
				Color = OpaqueColor(Color)
				PokeL(@*WindowData\Theme + ThemeColorOffset(), Color)
			EndIf
			
			If ColorType = #Color_Parent
				SetWindowColor(Window, RGB(Red(Color), Green(Color), Blue(Color)))
			EndIf
		EndProcedure
		
		Procedure WindowGetColor(Window, ColorType)
			Protected *WindowData.ThemedWindow = GetProp_(WindowID(Window), "UITK_WindowData"), Result
			
			If *WindowData = 0
				If ColorType = #Color_Parent
					ProcedureReturn GetWindowColor(Window)
				EndIf
				ProcedureReturn 0
			EndIf
			
			If FindMapElement(ThemeColorOffset(), Str(ColorType))
				Result = PeekL(@*WindowData\Theme + ThemeColorOffset())
			EndIf
			
			ProcedureReturn RGB(Red(Result), Green(Result), Blue(Result))
		EndProcedure
		
		; AddWindowMenu — translate a UITK FlatMenu into a native PB menubar attached
		; to the window. The FlatMenu remains usable as a popup via UITK::ShowFlatMenu;
		; this just gives the WM-drawn menubar a representation of its items so users
		; get a real menu on Linux. Each item is re-emitted via MenuItem with the same
		; numeric ID the FlatMenu was created with, so the user's existing
		; #PB_Event_Menu / EventMenu() handlers wire up identically. The PB menu is
		; created lazily on first call and cached on the window via UITK_PropMap.
		Procedure AddWindowMenu(Window, Menu, Title.s)
			Window_NativeMenu(Window, Menu, Title)
		EndProcedure
	CompilerEndIf	;}
	
	;{ Advanced drag & drop
	; A long note, to not attempt to reinvent the wheel in 3 year when I'll have forgotten why I did this:
	; Why a *low-level* (WH_MOUSE_LL) hook, and not something lighter? During DragPrivate() the OS runs
	; a modal DoDragDrop loop. Inside it, two lighter options both go blind while the cursor is over our
	; own CanvasGadgets (which take the mouse capture): PB's SetDragCallback / IDropSource::GiveFeedback
	; stalls, and a thread-scoped WH_MOUSE hook never sees the moves (they don't pass through our queue).
	; WH_MOUSE_LL fires on raw input below all of that, so the preview keeps up everywhere. It is live
	; only between ShowPreview and HidePreview, so the system-wide reach lasts just the drag.
	; Linux/Mac equivalent would use a GTK drag icon or X11 cursor image : out of scope for now.
	CompilerIf #PB_Compiler_OS = #PB_OS_Windows
		Global ADNDWindow = OpenWindow(#PB_Any, 0, 0, 10, 10, "", #PB_Window_Invisible | #PB_Window_BorderLess, WindowID(TimerWindow)) ; Piggy-backs the timer window; a dedicated hidden UITK window would be cleaner.
		SetWindowLongPtr_(WindowID(ADNDWindow), #GWL_EXSTYLE, GetWindowLongPtr_(WindowID(ADNDWindow), #GWL_EXSTYLE) | #WS_EX_LAYERED | #WS_EX_TRANSPARENT | #WS_EX_NOACTIVATE | #WS_EX_TOOLWINDOW)
		SetLayeredWindowAttributes_(WindowID(ADNDWindow), 0, 128, #LWA_ALPHA)
		Global ADNDGadget = ImageGadget(#PB_Any, 0, 0, 1, 1, 0)
		Global ADNDHook, *DropCallback
		Global ADND_OffsetX, ADND_OffsetY
		Global ADND_User32 = User32Library, ADND_Shcore = OpenLibrary(#PB_Any, "shcore.dll")
		Global *ADND_SetThreadDpiContext, *ADND_DpiForMonitor
		If ADND_User32 : *ADND_SetThreadDpiContext = GetFunction(ADND_User32, "SetThreadDpiAwarenessContext") : EndIf
		If ADND_Shcore : *ADND_DpiForMonitor = GetFunction(ADND_Shcore, "GetDpiForMonitor") : EndIf
		
		; MSLLHOOKSTRUCT\pt is in physical pixels whatever the process's DPI awareness
		Procedure ADND_Hook(nCode, wParam, *p.POINT)
			Protected Old, DpiX.l, DpiY.l, OffsetX = ADND_OffsetX, OffsetY = ADND_OffsetY
			If nCode >= 0
				If *ADND_SetThreadDpiContext And *ADND_DpiForMonitor ; place the card in pixels from a per-monitor context, whatever the process's awareness
					Old = CallFunctionFast(*ADND_SetThreadDpiContext, -4) ; PER_MONITOR_AWARE_V2
					If Old = 0 : Old = CallFunctionFast(*ADND_SetThreadDpiContext, -3) : EndIf ; PER_MONITOR_AWARE
					If Old And CallFunctionFast(*ADND_DpiForMonitor, MonitorFromWindow_(WindowID(ADNDWindow), #MONITOR_DEFAULTTONEAREST), 0, @DpiX, @DpiY) = 0
						OffsetX = OffsetX * DpiX / 96 ; the offsets are in points
						OffsetY = OffsetY * DpiY / 96
					EndIf
				EndIf
				SetWindowPos_(WindowID(ADNDWindow), 0, *p\x + OffsetX, *p\y + OffsetY, 0, 0, #SWP_NOSIZE | #SWP_NOACTIVATE | #SWP_NOREDRAW)
				If Old : CallFunctionFast(*ADND_SetThreadDpiContext, Old) : EndIf
			EndIf
			ProcedureReturn CallNextHookEx_(#NUL, nCode, wParam, *p)
		EndProcedure
		
		Procedure ADND_ShowPreview(ImageID)
			Protected HBitmap.BITMAP
			
			GetObject_(ImageID, SizeOf(BITMAP), @HBitmap)
			ResizeWindow(ADNDWindow, DesktopUnscaledX(DesktopMouseX()) + ADND_OffsetX, DesktopUnscaledY(DesktopMouseY()) + ADND_OffsetY, DesktopUnscaledX(HBitmap\bmWidth), DesktopUnscaledY(HBitmap\bmHeight))	; the bitmap is pixels, the window points
			SetGadgetState(ADNDGadget, ImageID)	
			SetLayeredWindowAttributes_(WindowID(ADNDWindow), 0, 128, #LWA_ALPHA)	; DragPreviewVisible(#False) must not outlast its drag
			HideWindow(ADNDWindow, #False, #PB_Window_NoActivate)
			ADNDHook = SetWindowsHookEx_(#WH_MOUSE_LL, @ADND_Hook(), GetModuleHandle_(0), 0)
		EndProcedure
		
		Procedure ADND_HidePreview()
			If ADNDHook
				UnhookWindowsHookEx_(ADNDHook)
				ADNDHook = 0
			EndIf
			ShowWindow_(WindowID(ADNDWindow), #SW_HIDE)	; HideWindow would activate its owner, the timer window
		EndProcedure
		
		Macro ADND_Drag(DragCall)	; the PB drag runs its own loop: the preview is shown around it, and its result is the drop's
			Protected Result
			
			ADND_OffsetX = OffsetX
			ADND_OffsetY = OffsetY
			ADND_ShowPreview(ImageID)
			Result = DragCall
			ADND_HidePreview()
			
			ProcedureReturn Result
		EndMacro
		
		Procedure AdvancedDragPrivate(Type, ImageID, OffsetX, OffsetY, Action = #PB_Drag_Copy)
			ADND_Drag(DragPrivate(Type, Action))
		EndProcedure
		
		Procedure AdvancedDragFiles(File.s, ImageID, OffsetX, OffsetY, Action = #PB_Drag_Copy)
			ADND_Drag(DragFiles(File, Action))
		EndProcedure
		
		Procedure AdvancedDragText(Text.s, ImageID, OffsetX, OffsetY, Action = #PB_Drag_Copy)
			ADND_Drag(DragText(Text, Action))
		EndProcedure
		
		Procedure AdvancedDragImage(ImageID, OffsetX, OffsetY, Action = #PB_Drag_Copy)
			ADND_Drag(DragImage(ImageID, Action))
		EndProcedure
		
		
		Procedure.i AdvancedDragActive()
			ProcedureReturn Bool(ADNDHook <> 0)
		EndProcedure
		
		Procedure DragPreviewVisible(State)
			If ADNDHook	; Only meaningful during an active AdvancedDrag
				If State
					SetLayeredWindowAttributes_(WindowID(ADNDWindow), 0, 128, #LWA_ALPHA)
				Else
					SetLayeredWindowAttributes_(WindowID(ADNDWindow), 0, 0, #LWA_ALPHA)
				EndIf
			EndIf
		EndProcedure
		
	CompilerElseIf #PB_Compiler_OS = #PB_OS_MacOS
		; Cocoa: PB's Drag*() only fill a pasteboard, a drag source exists only for its table/outline gadgets. A canvas starts the session itself, and Cocoa draws the preview.
		ImportC ""
			objc_getProtocol(Name.p-ascii)
			class_addProtocol(*Class, *Protocol)
		EndImport
		
		Global *Cocoa_DragSource, Cocoa_DragMask, Cocoa_DragActive, Cocoa_DragResult, *Cocoa_DragSession, *Cocoa_DragImage, *Cocoa_DragEmptyImage, Cocoa_DragHidden
		
		Structure Cocoa_BlockDescriptor
			Reserved.i
			Size.i
		EndStructure
		
		Structure Cocoa_Block				; the ABI of a global ObjC block literal, for the APIs that only take a block
			*Isa
			Flags.l
			Reserved.l
			*Invoke
			*Descriptor.Cocoa_BlockDescriptor
		EndStructure
		
		Global Cocoa_PreviewBlockDescriptor.Cocoa_BlockDescriptor, Cocoa_PreviewBlock.Cocoa_Block
		Global Cocoa_DropFormat, *Cocoa_DropTarget, Cocoa_DropX, Cocoa_DropY, *DropCallback
		Global NewList Cocoa_DropTypes.s()
		Declare DropCallback(TargetHandle, State, Format, Action, x, y)
		
		ProcedureC.i Cocoa_DragSourceMask(*Self, *Sel, *Session, Context)
			ProcedureReturn Cocoa_DragMask		; PB's #PB_Drag_Copy / Link / Move are NSDragOperationCopy / Link / Move
		EndProcedure
		
		Procedure Cocoa_DropTargetAt(*Screen.NSPoint, *X.Integer, *Y.Integer)
			Protected Number, *Window, *Content, *View, *Types, Local.NSPoint, Point.NSPoint, Bounds.NSRect, Name.s
			
			Number = CocoaMessage(0, 0, "NSWindow windowNumberAtPoint:@", *Screen, "belowWindowWithWindowNumber:", 0)
			*Window = CocoaMessage(0, CocoaMessage(0, 0, "NSApplication sharedApplication"), "windowWithWindowNumber:", Number)
			If *Window = 0
				ProcedureReturn 0
			EndIf
			CocoaMessage(@Local, *Window, "convertPointFromScreen:@", *Screen)
			*Content = CocoaMessage(0, *Window, "contentView")
			*View = CocoaMessage(0, CocoaMessage(0, *Content, "superview"), "hitTest:@", @Local)
			While *View
				*Types = CocoaMessage(0, *View, "registeredDraggedTypes")
				ForEach Cocoa_DropTypes()
					Name = Cocoa_DropTypes()		; @ on a list element is its address, not its characters
					If CocoaMessage(0, *Types, "containsObject:$", @Name)
						CocoaMessage(@Point, *View, "convertPoint:@", @Local, "fromView:", 0)
						If Not CocoaMessage(0, *View, "isFlipped")
							CocoaMessage(@Bounds, *View, "bounds")
							Point\y = Bounds\size\height - Point\y
						EndIf
						*X\i = Point\x : *Y\i = Point\y
						If *View = *Content
							ProcedureReturn *Window
						EndIf
						ProcedureReturn *View
					EndIf
				Next
				*View = CocoaMessage(0, *View, "superview")
			Wend
		EndProcedure
		
		ProcedureC Cocoa_DragSourceMoved(*Self, *Sel, *Session, X.d, Y.d)	; PB's Cocoa drop side never calls SetDropCallback(): the source drives it
			Protected Screen.NSPoint, *Target, TX, TY
			Screen\x = X : Screen\y = Y
			*Target = Cocoa_DropTargetAt(@Screen, @TX, @TY)
			If *Target <> *Cocoa_DropTarget
				If *Cocoa_DropTarget
					DropCallback(*Cocoa_DropTarget, #PB_Drag_Leave, Cocoa_DropFormat, Cocoa_DragMask, Cocoa_DropX, Cocoa_DropY)
				EndIf
				*Cocoa_DropTarget = *Target
				If *Target
					DropCallback(*Target, #PB_Drag_Enter, Cocoa_DropFormat, Cocoa_DragMask, TX, TY)
				EndIf
			ElseIf *Target
				DropCallback(*Target, #PB_Drag_Update, Cocoa_DropFormat, Cocoa_DragMask, TX, TY)
			EndIf
			Cocoa_DropX = TX : Cocoa_DropY = TY
		EndProcedure
		
		ProcedureC Cocoa_DragSourceEnded(*Self, *Sel, *Session, X.d, Y.d, Operation)
			If *Cocoa_DropTarget
				If Operation
					DropCallback(*Cocoa_DropTarget, #PB_Drag_Finish, Cocoa_DropFormat, Cocoa_DragMask, Cocoa_DropX, Cocoa_DropY)
				Else
					DropCallback(*Cocoa_DropTarget, #PB_Drag_Leave, Cocoa_DropFormat, Cocoa_DragMask, Cocoa_DropX, Cocoa_DropY)
				EndIf
				*Cocoa_DropTarget = 0
			EndIf
			Cocoa_DragResult = Operation
			Cocoa_DragActive = #False
		EndProcedure
		
		ProcedureC Cocoa_PreviewItem(*Block, *Item, Index, *Stop)
			Protected Frame.NSRect
			If Index = 0
				CocoaMessage(@Frame, *Item, "draggingFrame")
				If Cocoa_DragHidden
					CocoaMessage(0, *Item, "setDraggingFrame:@", @Frame, "contents:", *Cocoa_DragEmptyImage)
				Else
					CocoaMessage(0, *Item, "setDraggingFrame:@", @Frame, "contents:", *Cocoa_DragImage)
				EndIf
			EndIf
		EndProcedure
		
		Procedure Cocoa_PasteboardItem()
			ProcedureReturn CocoaMessage(0, CocoaMessage(0, CocoaMessage(0, 0, "NSPasteboardItem alloc"), "init"), "autorelease")
		EndProcedure
		
		Procedure Cocoa_Drag(*Items, ImageID, OffsetX, OffsetY, Action)	; *Items: NSArray of pasteboard writers. The preview's top-left sits at the cursor + Offset, as on Windows
			Protected *Event = CocoaMessage(0, CocoaMessage(0, 0, "NSApplication sharedApplication"), "currentEvent"), *Window, *Content, *View
			Protected Point.NSPoint, Frame.NSRect, Size.NSSize, *Dragging, *Writer, *DraggingItems, Index, *Class, *App, *Until, *Next, Mode.s = "kCFRunLoopDefaultMode"
			
			If *Event = 0 Or CocoaMessage(0, *Items, "count") = 0
				ProcedureReturn #PB_Drag_None
			EndIf
			*Window = CocoaMessage(0, *Event, "window")
			If *Window = 0
				ProcedureReturn #PB_Drag_None
			EndIf
			
			*Content = CocoaMessage(0, *Window, "contentView")
			CocoaMessage(@Point, *Event, "locationInWindow")
			CocoaMessage(@Point, CocoaMessage(0, *Content, "superview"), "convertPoint:@", @Point, "fromView:", 0)
			*View = CocoaMessage(0, *Content, "hitTest:@", @Point)
			If *View = 0
				ProcedureReturn #PB_Drag_None
			EndIf
			CocoaMessage(@Point, *Event, "locationInWindow")
			CocoaMessage(@Point, *View, "convertPoint:@", @Point, "fromView:", 0)
			
			If *Cocoa_DragSource = 0
				*Class = objc_allocateClassPair(objc_getClass("NSObject"), "UITK_DragSource", 0)
				class_addMethod(*Class, sel_registerName("draggingSession:sourceOperationMaskForDraggingContext:"), @Cocoa_DragSourceMask(), UTF8("Q32@0:8@16q24"))	; a C string, kept for the class's lifetime
				class_addMethod(*Class, sel_registerName("draggingSession:endedAtPoint:operation:"), @Cocoa_DragSourceEnded(), UTF8("v48@0:8@16{CGPoint=dd}24Q40"))
				class_addMethod(*Class, sel_registerName("draggingSession:movedToPoint:"), @Cocoa_DragSourceMoved(), UTF8("v40@0:8@16{CGPoint=dd}24"))
				class_addProtocol(*Class, objc_getProtocol("NSDraggingSource"))
				objc_registerClassPair(*Class)
				*Cocoa_DragSource = CocoaMessage(0, CocoaMessage(0, *Class, "alloc"), "init")
			EndIf
			Cocoa_DragMask = Action
			
			If ImageID
				CocoaMessage(@Size, ImageID, "size")
			EndIf
			Frame\origin\x = Point\x + OffsetX
			Frame\size\width = Size\width
			Frame\size\height = Size\height
			If CocoaMessage(0, *View, "isFlipped")
				Frame\origin\y = Point\y + OffsetY
			Else
				Frame\origin\y = Point\y - OffsetY - Size\height
			EndIf
			
			*DraggingItems = CocoaMessage(0, 0, "NSMutableArray array")
			For Index = 0 To CocoaMessage(0, *Items, "count") - 1
				*Writer = CocoaMessage(0, *Items, "objectAtIndex:", Index)
				*Dragging = CocoaMessage(0, CocoaMessage(0, CocoaMessage(0, 0, "NSDraggingItem alloc"), "initWithPasteboardWriter:", *Writer), "autorelease")
				CocoaMessage(0, *Dragging, "setDraggingFrame:@", @Frame, "contents:", Bool(Index = 0) * ImageID)	; one preview, for the first item
				CocoaMessage(0, *DraggingItems, "addObject:", *Dragging)
			Next
			
			*Cocoa_DragSession = CocoaMessage(0, *View, "beginDraggingSessionWithItems:", *DraggingItems, "event:", *Event, "source:", *Cocoa_DragSource)
			If *Cocoa_DragSession = 0
				ProcedureReturn #PB_Drag_None
			EndIf
			*Cocoa_DragImage = ImageID
			Cocoa_DragHidden = #False
			Cocoa_DragActive = #True
			Cocoa_DragResult = #PB_Drag_None
			*Cocoa_DropTarget = 0
			
			*App = CocoaMessage(0, 0, "NSApplication sharedApplication")
			*Until = CocoaMessage(0, 0, "NSDate distantFuture")
			While Cocoa_DragActive		; a Cocoa session is not modal: pump AppKit, not PB, until endedAtPoint: so the result is the drop's, as on Windows
				*Next = CocoaMessage(0, *App, "nextEventMatchingMask:", -1, "untilDate:", *Until, "inMode:$", @Mode, "dequeue:", #YES)
				If *Next
					CocoaMessage(0, *App, "sendEvent:", *Next)
				EndIf
			Wend
			*Cocoa_DragSession = 0
			*Cocoa_DragImage = 0
			ProcedureReturn Cocoa_DragResult
		EndProcedure
		
		Procedure AdvancedDragPrivate(Type, ImageID, OffsetX, OffsetY, Action = #PB_Drag_Copy)
			Protected *Item = Cocoa_PasteboardItem(), Value.s = Str(Type), Format.s = "pb.private." + Str(Type)	; the type PB's EnableGadgetDrop() registers, see PB_DragDrop_GetPrivateType
			CocoaMessage(0, *Item, "setString:$", @Value, "forType:$", @Format)
			Cocoa_DropFormat = #PB_Drop_Private : ClearList(Cocoa_DropTypes()) : AddElement(Cocoa_DropTypes()) : Cocoa_DropTypes() = Format
			ProcedureReturn Cocoa_Drag(CocoaMessage(0, 0, "NSArray arrayWithObject:", *Item), ImageID, OffsetX, OffsetY, Action)
		EndProcedure
		
		Procedure AdvancedDragFiles(File.s, ImageID, OffsetX, OffsetY, Action = #PB_Drag_Copy)	; File: one path per line, as DragFiles()
			Protected *Items = CocoaMessage(0, 0, "NSMutableArray array"), Index, Path.s
			For Index = 1 To CountString(File, Chr(10)) + 1
				Path = StringField(File, Index, Chr(10))
				If Path <> ""
					CocoaMessage(0, *Items, "addObject:", CocoaMessage(0, 0, "NSURL fileURLWithPath:$", @Path))
				EndIf
			Next
			Cocoa_DropFormat = #PB_Drop_Files : ClearList(Cocoa_DropTypes()) : AddElement(Cocoa_DropTypes()) : Cocoa_DropTypes() = "public.file-url" : AddElement(Cocoa_DropTypes()) : Cocoa_DropTypes() = "NSFilenamesPboardType"
			ProcedureReturn Cocoa_Drag(*Items, ImageID, OffsetX, OffsetY, Action)
		EndProcedure
		
		Procedure AdvancedDragText(Text.s, ImageID, OffsetX, OffsetY, Action = #PB_Drag_Copy)
			Protected *Item = Cocoa_PasteboardItem(), Format.s = "public.utf8-plain-text"
			CocoaMessage(0, *Item, "setString:$", @Text, "forType:$", @Format)
			Cocoa_DropFormat = #PB_Drop_Text : ClearList(Cocoa_DropTypes()) : AddElement(Cocoa_DropTypes()) : Cocoa_DropTypes() = Format : AddElement(Cocoa_DropTypes()) : Cocoa_DropTypes() = "NSStringPboardType"
			ProcedureReturn Cocoa_Drag(CocoaMessage(0, 0, "NSArray arrayWithObject:", *Item), ImageID, OffsetX, OffsetY, Action)
		EndProcedure
		
		Procedure AdvancedDragImage(ImageID, OffsetX, OffsetY, Action = #PB_Drag_Copy)
			Protected *Item = Cocoa_PasteboardItem(), Format.s = "public.tiff"
			CocoaMessage(0, *Item, "setData:", CocoaMessage(0, ImageID, "TIFFRepresentation"), "forType:$", @Format)
			Cocoa_DropFormat = #PB_Drop_Image : ClearList(Cocoa_DropTypes()) : AddElement(Cocoa_DropTypes()) : Cocoa_DropTypes() = Format : AddElement(Cocoa_DropTypes()) : Cocoa_DropTypes() = "NSTIFFPboardType"
			ProcedureReturn Cocoa_Drag(CocoaMessage(0, 0, "NSArray arrayWithObject:", *Item), ImageID, OffsetX, OffsetY, Action)
		EndProcedure
		
		Procedure DragPreviewVisible(State)
			Protected *Classes, Empty.NSSize
			
			If *Cocoa_DragSession = 0 Or *Cocoa_DragImage = 0 Or Bool(State = 0) = Cocoa_DragHidden
				ProcedureReturn
			EndIf
			Cocoa_DragHidden = Bool(State = 0)
			
			If Cocoa_PreviewBlock\Invoke = 0
				Cocoa_PreviewBlockDescriptor\Size = SizeOf(Cocoa_Block)
				Cocoa_PreviewBlock\Isa = dlsym_(-2, "_NSConcreteGlobalBlock")
				Cocoa_PreviewBlock\Flags = 1 << 28		; BLOCK_IS_GLOBAL: never copied, never freed
				Cocoa_PreviewBlock\Invoke = @Cocoa_PreviewItem()
				Cocoa_PreviewBlock\Descriptor = @Cocoa_PreviewBlockDescriptor
				Empty\width = 1 : Empty\height = 1
				*Cocoa_DragEmptyImage = CocoaMessage(0, CocoaMessage(0, 0, "NSImage alloc"), "initWithSize:@", @Empty)
			EndIf
			
			*Classes = CocoaMessage(0, 0, "NSArray arrayWithObject:", CocoaMessage(0, 0, "NSPasteboardItem class"))
			CocoaMessage(0, *Cocoa_DragSession, "enumerateDraggingItemsWithOptions:", 0, "forView:", 0, "classes:", *Classes, "searchOptions:", CocoaMessage(0, 0, "NSDictionary dictionary"), "usingBlock:", @Cocoa_PreviewBlock)
		EndProcedure
		Procedure.i AdvancedDragActive()
			ProcedureReturn Cocoa_DragActive
		EndProcedure
	CompilerElse
		; ---- Linux stubs for advanced drag & drop ----
		Procedure AdvancedDragPrivate(Type, ImageID, OffsetX, OffsetY, Action = #PB_Drag_Copy) : ProcedureReturn 0 : EndProcedure
		Procedure AdvancedDragFiles(File.s, ImageID, OffsetX, OffsetY, Action = #PB_Drag_Copy) : ProcedureReturn 0 : EndProcedure
		Procedure AdvancedDragText(Text.s, ImageID, OffsetX, OffsetY, Action = #PB_Drag_Copy)  : ProcedureReturn 0 : EndProcedure
		Procedure AdvancedDragImage(ImageID, OffsetX, OffsetY, Action = #PB_Drag_Copy)         : ProcedureReturn 0 : EndProcedure
		Procedure RegisterDropCallback(*Callback) : EndProcedure
		Procedure DragPreviewVisible(State) : EndProcedure
		Procedure.i AdvancedDragActive() : ProcedureReturn #False : EndProcedure
	CompilerEndIf
	
	CompilerIf #PB_Compiler_OS <> #PB_OS_Linux		; PB documents SetDropCallback() for every OS: TargetHandle is an HWND on Windows, an NSView on macOS
		Procedure DropCallback(TargetHandle, State, Format, Action, x, y)
			Protected *this.PB_Gadget, *GadgetData.GadgetData, Result = #True
			
			If FindMapElement(GadgetHandler(), Str(TargetHandle))
				*this = IsGadget(GadgetHandler())
				*GadgetData = *this\vt
				
				If *this\vt\DropHandler
					Result = CallFunctionFast(*this\vt\DropHandler, *GadgetData, State, Format, Action, x, y)
				ElseIf *DropCallback
					Result = CallFunctionFast(*DropCallback, TargetHandle, State, Format, Action, x, y)
				EndIf
			ElseIf *DropCallback
				Result = CallFunctionFast(*DropCallback, TargetHandle, State, Format, Action, x, y)
			EndIf
			
			ProcedureReturn Result
		EndProcedure
		
		Procedure RegisterDropCallback(*Callback)
			*DropCallback = *Callback
		EndProcedure
		
		SetDropCallback(@DropCallback())
	CompilerEndIf
	;}
	
	;{ The Weird
	; Those are bandaid on an open wound: fixes for problems that only emerged because of the strict adherence To PureBasic's internals. Might be worth reconsidering  when the great refactor comes in.
	
	CompilerIf #PB_Compiler_OS = #PB_OS_Windows
		; "UITK_KeepKeys" is set by whatever is taking typed text — a String for
		; its whole life, an inline editor for as long as it is open. It already
		; stops bare letters bubbling up as window shortcuts (see
		; ContainerChild_Handler); this asks the same question from outside, for
		; the keys that never bubble because the ACCELERATOR TABLE takes them
		; first. Del is the one that matters: a host that binds it to a delete
		; command deletes the very row whose name is being typed.
		Procedure.i KeyboardClaimed()
			ProcedureReturn Bool(GetProp_(GetFocus_(), "UITK_KeepKeys") <> 0)
		EndProcedure
		
		; Give a key the accelerator table swallowed back to whoever is typing. Non-character keys only (Del, arrows): a sent WM_KEYDOWN makes no WM_CHAR, and the canvas queues it for the next WindowEvent
		Procedure ForwardKeyToFocus(VirtualKey)
			Protected Focus = GetFocus_()
			
			If Focus = 0 Or GetProp_(Focus, "UITK_KeepKeys") = 0
				ProcedureReturn
			EndIf
			SendMessage_(Focus, #WM_KEYDOWN, VirtualKey, 0)
			SendMessage_(Focus, #WM_KEYUP, VirtualKey, 0)
		EndProcedure
	CompilerElseIf #PB_Compiler_OS = #PB_OS_MacOS
		Procedure.i KeyboardClaimed()
			Protected *Window = CocoaMessage(0, CocoaMessage(0, 0, "NSApplication sharedApplication"), "keyWindow")
			If *Window
				ProcedureReturn Bool(GetProp_(CocoaMessage(0, *Window, "firstResponder"), "UITK_KeepKeys") <> 0)
			EndIf
		EndProcedure
		
		Procedure ForwardKeyToFocus(VirtualKey)
			Protected *App = CocoaMessage(0, 0, "NSApplication sharedApplication"), *Event = CocoaMessage(0, *App, "currentEvent"), *Window = CocoaMessage(0, *App, "keyWindow"), *Focus
			If *Event = 0 Or *Window = 0 Or CocoaMessage(0, *Event, "type") <> 10
				ProcedureReturn
			EndIf
			*Focus = CocoaMessage(0, *Window, "firstResponder")
			If *Focus And GetProp_(*Focus, "UITK_KeepKeys")
				CocoaMessage(0, *Focus, "keyDown:", *Event)
			EndIf
		EndProcedure
	CompilerElse
		Procedure.i KeyboardClaimed() : ProcedureReturn #False : EndProcedure	; no accelerator table steals keys from a canvas outside Windows
		Procedure ForwardKeyToFocus(VirtualKey) : EndProcedure
	CompilerEndIf
	;}
	
	;Gadgets:
	;{ Button
	#Button_Margin = 3
	Structure ButtonData Extends GadgetData
		Toggle.b
	EndStructure
	
	Procedure Button_SetState(*this.PB_Gadget, State)	; as ButtonGadget: only a toggle has a state, 0 or 1
		Protected *GadgetData.ButtonData = *this\vt
		
		If *GadgetData\Toggle
			*GadgetData\State = Bool(State)
			RedrawObject()
		EndIf
	EndProcedure
	
	Procedure Button_Redraw(*GadgetData.ButtonData)
		Protected State
		
		With *GadgetData
			If \Enabled
				If \State And \MouseState = #Cold
					State = #Hot
				Else
					State = \MouseState
				EndIf
			Else
				State = #Disabled
			EndIf
			
			If \Border
				AddPathRoundedBox(\OriginX + 1, \OriginY + 1, \Width - 2, \Height - 2, \ThemeData\CornerRadius, \CornerType)
				VectorSourceColor(\ThemeData\LineColor[State])
				StrokePath(2, #PB_Path_Preserve)
			Else
				AddPathRoundedBox(\OriginX, \OriginY, \Width, \Height, \ThemeData\CornerRadius, \CornerType)
			EndIf
			
			VectorSourceColor(\ThemeData\BackColor[State])
			ClipPath(#PB_Path_Preserve)
			FillPath()
			
			VectorSourceColor(\ThemeData\TextColor[State])
			
			DrawVectorTextBlock(@\TextBlock, \OriginX + \HMargin, \OriginY + \VMargin, 145 + Bool(State <> #Disabled) * 110)
			
		EndWith
	EndProcedure
	
	Procedure Button_EventHandler(*GadgetData.ButtonData, *Event.Event)
		Protected Redraw
		
		With *GadgetData
			Select *Event\EventType
				Case #LeftClick
					If \Toggle
						\State = Bool(Not \State)
					EndIf
					
					PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
					
					\MouseState = #Warm
					Redraw = #True
					
				Case #MouseEnter
					\MouseState = #Warm
					Redraw = #True
					
				Case #MouseLeave
					\MouseState = #Cold
					Redraw = #True
					
				Case #KeyDown
					If *Event\Param = #PB_Shortcut_Space
						If \Toggle
							\State = Bool(Not \State)
						EndIf
						
						PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
						
						\MouseState = #Hot
						Redraw = #True
					EndIf
				Case #KeyUp
					If *Event\Param = #PB_Shortcut_Space
						\MouseState = #Cold
						Redraw = #True
					EndIf
				Case #LeftButtonDown
					\MouseState = #Hot
					Redraw = #True
			EndSelect
			
			If Redraw
				RedrawObject()
			EndIf
			
		EndWith
		
		ProcedureReturn Redraw
	EndProcedure
	
	Procedure Button_Meta(*GadgetData.ButtonData, *ThemeData, Gadget, x, y, Width, Height, Text.s, Flags)
		*GadgetData\ThemeData = *ThemeData
		InitializeObject(Button)
		
		With *GadgetData
			\Toggle = Bool(Flags & #Button_Toggle)
			\TextBlock\OriginalText = Text
			
			; Button alignment is different from default alignment.
			If Flags & #VAlignTop
				\TextBlock\VAlign = #VAlignTop
			ElseIf Flags & #VAlignBottom
				\TextBlock\VAlign = #VAlignBottom
			Else
				\TextBlock\VAlign = #VAlignCenter
			EndIf
			
			If Flags & #HAlignLeft
				*GadgetData\TextBlock\HAlign = #HAlignLeft
			ElseIf Flags & #HAlignRight
				*GadgetData\TextBlock\HAlign = #HAlignRight
			Else
				*GadgetData\TextBlock\HAlign = #HAlignCenter
			EndIf
			
			If \TextBlock\HAlign <> #HAlignCenter
				\HMargin = #Button_Margin + \Border
				\VMargin = #Button_Margin
			EndIf
			
			\TextBlock\Width = Width - \HMargin * 2
			\TextBlock\Height = Height - \VMargin * 2
			
			PrepareVectorTextBlock(@*GadgetData\TextBlock)
			\VT\SetGadgetState = @Button_SetState()
			
			; Enable only the needed events
			\SupportedEvent[#LeftClick] = #True
			\SupportedEvent[#LeftButtonDown] = #True
			\SupportedEvent[#MouseEnter] = #True
			\SupportedEvent[#MouseLeave] = #True
			\SupportedEvent[#KeyDown] = #True
			\SupportedEvent[#KeyUp] = #True
		EndWith
	EndProcedure
	
	Procedure Button(Gadget, x, y, Width, Height, Text.s, Flags = #Default)
		Protected Result, *this.PB_Gadget, *GadgetData.ButtonData, *ThemeData
		
		If AccessibilityMode
			Result = ButtonGadget(Gadget, x, y, Width, Height, Text.s, (Bool(Flags & #HAlignLeft) * #PB_Button_Left) | 
			                                                           (Bool(Flags & #HAlignRight) * #PB_Button_Right) |
			                                                           (Bool(Flags & #Button_Toggle) * #PB_Button_Toggle))
		Else
			Result = CanvasGadget(Gadget, x, y, Width, Height, #PB_Canvas_Keyboard)
			
			If Result
				CreateGadgetObject(ButtonData)
				Button_Meta(*GadgetData, *ThemeData, Gadget, x, y, Width, Height, Text.s, Flags)
				
				RedrawObject()
				
			EndIf
		EndIf
		
		ProcedureReturn Result
	EndProcedure
	;}
	
	;{ Toggle
	#ToggleSize = 24
	
	Structure ToggleData Extends GadgetData
	EndStructure
	
	Procedure Toggle_Redraw(*GadgetData.ToggleData)
		Protected X, Y
		
		With *GadgetData
			VectorSourceColor(\ThemeData\TextColor[\MouseState])
			
			If \TextBlock\HAlign = #HAlignRight
				DrawVectorTextBlock(@\TextBlock, X + \HMargin * 2, Y)
				X = \OriginX + #ToggleSize * 0.5 + BorderMargin
			Else
				DrawVectorTextBlock(@\TextBlock, X, Y)
				X = \OriginX + \Width - #ToggleSize * 1.5 - BorderMargin
			EndIf
			
			Y = \OriginY + Floor((\Height - #ToggleSize) * 0.5 + #ToggleSize * 0.5)
			
			AddPathCircle(X, Y, #ToggleSize * 0.5, 0, 360, #PB_Path_Default)
			AddPathCircle(#ToggleSize * 0.5, 0, #ToggleSize * 0.5, 0, 360, #PB_Path_Relative)
			AddPathBox(-#ToggleSize * 1.5, -#ToggleSize * 0.5, #ToggleSize, #ToggleSize, #PB_Path_Relative)
			
			If \State
				X + #ToggleSize
				VectorSourceColor(\ThemeData\Special2[\MouseState])
				FillPath(#PB_Path_Winding)
				AddPathCircle(X, Y, #ToggleSize * 0.37)
				VectorSourceColor(\ThemeData\Highlight)
				FillPath()
				
				VectorSourceColor(\ThemeData\Special2[\MouseState])
				MovePathCursor(X - #ToggleSize * 0.26, Y, #PB_Path_Default)
				AddPathLine(#ToggleSize * 0.18, #ToggleSize * 0.18, #PB_Path_Relative)
				AddPathLine(#ToggleSize * 0.27, #ToggleSize * -0.37, #PB_Path_Relative)
				
				StrokePath(2)
			Else
				VectorSourceColor(\ThemeData\FrontColor[\MouseState])
				FillPath(#PB_Path_Winding)
				AddPathCircle(X, Y, #ToggleSize * 0.37)
				VectorSourceColor(\ThemeData\Highlight)
				FillPath()
				
				VectorSourceColor(\ThemeData\FrontColor[\MouseState])
				MovePathCursor(X - #ToggleSize * 0.18, Y - #ToggleSize * 0.18, #PB_Path_Default)
				AddPathLine(#ToggleSize * 0.36, #ToggleSize * 0.36, #PB_Path_Relative)
				MovePathCursor(0, #ToggleSize * -0.36, #PB_Path_Relative)
				AddPathLine(#ToggleSize * -0.36, #ToggleSize * 0.36, #PB_Path_Relative)
				StrokePath(2)
			EndIf
			
		EndWith
	EndProcedure
	
	Procedure Toggle_EventHandler(*GadgetData.ToggleData, *Event.Event)
		Protected Redraw
		
		With *GadgetData
			Select *Event\EventType
				Case #MouseEnter
					\MouseState = #Warm
					Redraw = #True
					
				Case #MouseLeave
					\MouseState = #Cold
					Redraw = #True
					
				Case #LeftClick
					\State = Bool(Not \State)
					PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
					
					\MouseState = #Warm
					Redraw = #True
					
				Case #KeyDown
					If *Event\Param = #PB_Shortcut_Space
						\State = Bool(Not \State)
						PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
						Redraw = #True
					EndIf
			EndSelect
			
			If Redraw
				RedrawObject()
			EndIf
			
		EndWith
		
		ProcedureReturn Redraw
	EndProcedure
	
	Procedure Toggle_Meta(*GadgetData.ToggleData, *ThemeData, Gadget, x, y, Width, Height, Text.s, Flags)
		*GadgetData\ThemeData = *ThemeData
		InitializeObject(Toggle)
		
		With *GadgetData
			\TextBlock\Width = Width - #ToggleSize * 2 - BorderMargin * 2
			\TextBlock\Height = Height - BorderMargin * 2
			\TextBlock\OriginalText = Text
			\HMargin = #ToggleSize + BorderMargin
			\VMargin = BorderMargin
			
			If Flags & #HAlignCenter
				\TextBlock\HAlign = #HAlignLeft
			EndIf
			
			\TextBlock\VAlign = #VAlignCenter
			
			PrepareVectorTextBlock(@*GadgetData\TextBlock)
			
			; Enable only the needed events
			\SupportedEvent[#LeftClick] = #True
			\SupportedEvent[#LeftButtonDown] = #True
			\SupportedEvent[#MouseEnter] = #True
			\SupportedEvent[#MouseLeave] = #True
			\SupportedEvent[#KeyDown] = #True
			\SupportedEvent[#KeyUp] = #True
		EndWith
	EndProcedure
	
	Procedure Toggle(Gadget, x, y, Width, Height, Text.s, Flags = #Default)
		Protected Result, *this.PB_Gadget, *GadgetData.ToggleData, *ThemeData
		
		Result = CanvasGadget(Gadget, x, y, Width, Height, #PB_Canvas_Keyboard)
		
		If Result
			CreateGadgetObject(ToggleData)
			Toggle_Meta(*GadgetData, *ThemeData, Gadget, x, y, Width, Height, Text.s, Flags)
			
			RedrawObject()
		EndIf
		
		ProcedureReturn Result
	EndProcedure
	
	;}
	
	;{ Checkbox
	#CheckBoxSize = 20
	
	Structure CheckBoxData Extends GadgetData
	EndStructure
	
	Procedure CheckBox_Redraw(*GadgetData.CheckBoxData)
		Protected X, Y
		
		With *GadgetData
			VectorSourceColor(\ThemeData\TextColor[\MouseState])
			
			If \TextBlock\HAlign = #HAlignRight
				DrawVectorTextBlock(@\TextBlock, X + \HMargin * 2, Y)
				X = \OriginX + BorderMargin
			Else
				DrawVectorTextBlock(@\TextBlock, X, Y)
				X = \OriginX + \Width - #CheckBoxSize - BorderMargin
			EndIf
			
			Y = Floor(\OriginY + (\Height - #CheckBoxSize) * 0.5)
			
			VectorSourceColor(\ThemeData\FrontColor[\MouseState])
			AddPathBox(X, Y, #CheckBoxSize, #CheckBoxSize)
			AddPathBox(X + #CheckBoxSize * 0.1, Y + #CheckBoxSize * 0.1, #CheckBoxSize * 0.8, #CheckBoxSize * 0.8)
			
			If \State = #True
				AddPathBox(X + #CheckBoxSize, Y, #CheckBoxSize * -0.25, #CheckBoxSize * 0.1)
				AddPathBox(X + #CheckBoxSize * 0.9, Y + #CheckBoxSize * 0.1, #CheckBoxSize * 0.1, #CheckBoxSize * 0.25)
				FillPath()
				
				VectorSourceColor(\ThemeData\FrontColor[\MouseState])
				
				MovePathCursor(X + #CheckBoxSize * 0.2, Y + #CheckBoxSize * 0.4)
				AddPathLine(#CheckBoxSize * 0.28, #CheckBoxSize * 0.28, #PB_Path_Relative)
				AddPathLine(#CheckBoxSize * 0.5, -#CheckBoxSize * 0.7, #PB_Path_Relative)
				
				StrokePath(2)
			Else
				FillPath()
				If \State = #PB_Checkbox_Inbetween
					AddPathBox(X + #CheckBoxSize * 0.25, Y + #CheckBoxSize * 0.25, #CheckBoxSize * 0.5, #CheckBoxSize * 0.5)
					VectorSourceColor(\ThemeData\FrontColor[\MouseState])
					FillPath()
				EndIf
			EndIf
		EndWith
	EndProcedure
	
	Procedure CheckBox_EventHandler(*GadgetData.CheckBoxData, *Event.Event)
		Protected Redraw
		
		With *GadgetData
			Select *Event\EventType
				Case #MouseEnter
					\MouseState = #Warm
					Redraw = #True
					
				Case #MouseLeave
					\MouseState = #Cold
					Redraw = #True
					
				Case #LeftClick
					If \State = #PB_Checkbox_Inbetween
						\State = #True
					Else
						\State = Bool(Not \State)
					EndIf
					PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
					
					\MouseState = #Warm
					Redraw = #True
					
				Case #KeyDown
					If *Event\Param = #PB_Shortcut_Space
						If \State = #PB_Checkbox_Inbetween
							\State = #True
						Else
							\State = Bool(Not \State)
						EndIf
						PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
						Redraw = #True
					EndIf
			EndSelect
			
			If Redraw
				RedrawObject()
			EndIf
			
		EndWith
		
		ProcedureReturn Redraw
	EndProcedure
	
	Procedure CheckBox_Meta(*GadgetData.CheckBoxData, *ThemeData, Gadget, x, y, Width, Height, Text.s, Flags)
		*GadgetData\ThemeData = *ThemeData
		InitializeObject(CheckBox)
		
		With *GadgetData
			\TextBlock\Width = Width - #CheckBoxSize - BorderMargin * 2
			\TextBlock\Height = Height - BorderMargin * 2
			\TextBlock\OriginalText = Text
			\HMargin = #CheckBoxSize * 0.5 + BorderMargin
			\VMargin = BorderMargin
			
			If Flags & #HAlignCenter
				\TextBlock\HAlign = #HAlignLeft
			EndIf
			
			\TextBlock\VAlign = #VAlignCenter
			
			PrepareVectorTextBlock(@*GadgetData\TextBlock)
			
			; Enable only the needed events
			\SupportedEvent[#LeftClick] = #True
			\SupportedEvent[#LeftButtonDown] = #True
			\SupportedEvent[#MouseEnter] = #True
			\SupportedEvent[#MouseLeave] = #True
			\SupportedEvent[#KeyDown] = #True
			\SupportedEvent[#KeyUp] = #True
		EndWith
	EndProcedure
	
	Procedure CheckBox(Gadget, x, y, Width, Height, Text.s, Flags = #Default)
		Protected Result, *this.PB_Gadget, *GadgetData.CheckBoxData, *ThemeData 
		
		If AccessibilityMode
			Result = CheckBoxGadget(Gadget, x, y, Width, Height, Text, (Bool(Flags & #HAlignRight) * #PB_CheckBox_Right) |
			                                                           (Bool(Flags & #HAlignCenter) * #PB_CheckBox_Center) |
			                                                           #PB_CheckBox_ThreeState)
		Else
			Result = CanvasGadget(Gadget, x, y, Width, Height, #PB_Canvas_Keyboard)
			
			If Result
				CreateGadgetObject(CheckBoxData)
				CheckBox_Meta(*GadgetData, *ThemeData, Gadget, x, y, Width, Height, Text.s, Flags)
				
				RedrawObject()
			EndIf
		EndIf
		
		ProcedureReturn Result
	EndProcedure
	
	;}
	
	;{ String
	Structure String_CharacterData
		Char.s
		Width.d
		Position.d
	EndStructure
	
	Structure StringData Extends GadgetData
		Timer.i
		Caret.i
		AlignmentOffset.i
		CaretVisible.i
		CaretPosition.i
		TextPositionX.i
		TextPositionY.i
		String.s
		SelectionPosition.i
		SelectionLength.i
		CaretHeight.l
		List CharacterData.String_CharacterData()
		Selecting.b
		Focus.b
	EndStructure
	
	Macro String_SupportedEvents()
		*GadgetData\SupportedEvent[#Focus] = #True
		*GadgetData\SupportedEvent[#LostFocus] = #True
		*GadgetData\SupportedEvent[#MouseMove] = #True
		*GadgetData\SupportedEvent[#LeftButtonDown] = #True
		*GadgetData\SupportedEvent[#LeftButtonUp] = #True
		*GadgetData\SupportedEvent[#KeyDown] = #True
		*GadgetData\SupportedEvent[#KeyUp] = #True
		*GadgetData\SupportedEvent[#Input] = #True
	EndMacro
	
	Procedure String_AlignOffset(*GadgetData.StringData, Finish.d)
		With *GadgetData
			If \TextBlock\HAlign = #HAlignCenter
				\AlignmentOffset = (\Width - Finish) * 0.5
			ElseIf \TextBlock\HAlign = #HAlignRight
				\AlignmentOffset = \Width - Finish - BorderMargin - 1
			Else
				\AlignmentOffset = 0
			EndIf
		EndWith
	EndProcedure
	
	Procedure.i String_PlaceCaret(*GadgetData.StringData, Anchor = -1)
		Protected Caret.d, View.d, Start, Finish.d, Margin, Edge, Was, X.d
		
		With *GadgetData
			If Not SelectElement(\CharacterData(), \CaretPosition)
				ProcedureReturn #False
			EndIf
			Was = \AlignmentOffset
			Caret = \CharacterData()\Position
			View = Caret
			
			If Anchor >= 0 And SelectElement(\CharacterData(), Anchor)
				View = \CharacterData()\Position
			EndIf
			
			Start = \TextPositionX
			LastElement(\CharacterData())
			Finish = \CharacterData()\Position
			
			Margin = BorderMargin
			Edge = \Width - Margin - 1
			
			If Finish - Start <= Edge - Margin
				String_AlignOffset(*GadgetData, Finish)
			Else
				If View + \AlignmentOffset > Edge
					\AlignmentOffset = Edge - View
				ElseIf View + \AlignmentOffset < Margin
					\AlignmentOffset = Margin - View
				EndIf
				
				\AlignmentOffset = Min(\AlignmentOffset, Margin - Start)
				\AlignmentOffset = Max(\AlignmentOffset, Edge - Finish)
			EndIf
			SelectElement(\CharacterData(), \CaretPosition)
			
			X = \AlignmentOffset + Caret
			If X < Margin Or X > Edge
				ResizeGadget(\Caret, -10, #PB_Ignore, #PB_Ignore, #PB_Ignore)
			Else
				ResizeGadget(\Caret, \OriginX + Round(X, #PB_Round_Nearest), #PB_Ignore, #PB_Ignore, #PB_Ignore)
			EndIf
			
			ProcedureReturn Bool(\AlignmentOffset <> Was)
		EndWith
	EndProcedure
	
	Procedure String_ProcessString(*GadgetData.StringData)
		Protected Loop, CharacterCount, Position.d
		
		With *GadgetData
			Position = \TextPositionX
			ClearList(\CharacterData())
			CharacterCount = Len(\String)
			
			StartCanvasVectorDrawing(\Gadget)
			
			VectorFont(\TextBlock\FontID, \TextBlock\FontScale)
			
			For Loop = 1 To CharacterCount
				AddElement(\CharacterData())
				\CharacterData()\Char = Mid(\String, Loop, 1)
				\CharacterData()\Width = VectorTextWidth(\CharacterData()\Char)
				\CharacterData()\Position = Position
				Position + \CharacterData()\Width
			Next
			
			String_AlignOffset(*GadgetData, Position)
			
			AddElement(\CharacterData())
			\CharacterData()\Position = Position
			
			If \CaretPosition > CharacterCount
				\CaretPosition = CharacterCount
			EndIf
			
			StopVectorDrawing()
		EndWith
	EndProcedure
	
	Declare String_CaretRedraw(*GadgetData.StringData, Timer)
	
	Procedure String_ShowCaret(*GadgetData.StringData)
		With *GadgetData
			HideGadget(\Caret, #False)
			\CaretVisible = #True
			RemoveGadgetTimer(\Timer)
			\Timer = AddGadgetTimer(*GadgetData, 600, @String_CaretRedraw())
		EndWith
	EndProcedure
	
	Procedure String_HitTest(*GadgetData.StringData, MouseX)
		Protected X.d, Index
		
		With *GadgetData
			X = MouseX - \AlignmentOffset
			Index = ListSize(\CharacterData()) - 1
			ForEach \CharacterData()
				If \CharacterData()\Position + \CharacterData()\Width * 0.5 > X
					Index = ListIndex(\CharacterData())
					Break
				EndIf
			Next
		EndWith
		
		ProcedureReturn Index
	EndProcedure
	
	Procedure String_MoveCaret(*GadgetData.StringData, Target, Extend)
		With *GadgetData
			Target = Max(0, Min(Target, ListSize(\CharacterData()) - 1))
			
			If Extend
				If \SelectionPosition = -1
					\SelectionPosition = \CaretPosition
				EndIf
				\SelectionLength = Target - \SelectionPosition
				If \SelectionLength = 0
					\SelectionPosition = -1
				EndIf
			Else
				\SelectionPosition = -1
				\SelectionLength = 0
			EndIf
			
			\CaretPosition = Target
			String_PlaceCaret(*GadgetData)
			String_ShowCaret(*GadgetData)
		EndWith
		
		ProcedureReturn #True
	EndProcedure
	
	Procedure String_Relayout(*GadgetData.StringData)
		With *GadgetData
			StartCanvasVectorDrawing(\Gadget)
			VectorFont(\TextBlock\FontID, \TextBlock\FontScale)
			\CaretHeight = Ceil( VectorTextHeight("Oh!"))
			StopVectorDrawing()
			
			\TextPositionX = BorderMargin * Bool(\TextBlock\HAlign = #HAlignLeft)
			\TextPositionY = Round((\Height - \CaretHeight) * 0.5, #PB_Round_Nearest) - 1
			ResizeGadget(\Caret, #PB_Ignore, \OriginY + \TextPositionY + 1, #PB_Ignore, \CaretHeight)
			
			String_ProcessString(*GadgetData)
			If \Focus
				String_PlaceCaret(*GadgetData)
			Else
				String_PlaceCaret(*GadgetData, 0)	; nobody is typing: show the start of the text
			EndIf
		EndWith
	EndProcedure
	
	Procedure String_CaretColor(*GadgetData.StringData)
		With *GadgetData
			SetGadgetColor(\Caret, #PB_Gadget_BackColor, RGB(Red(\ThemeData\TextColor[#Cold]), Green(\ThemeData\TextColor[#Cold]), Blue(\ThemeData\TextColor[#Cold])))
		EndWith
	EndProcedure
	
	Procedure String_Redraw(*GadgetData.StringData)
		Protected Loop, Size.d, Position.d, Extent.d, Text.s
		
		With *GadgetData
			If \Border
				AddPathRoundedBox(\OriginX + 1, \OriginY + 1, \Width - 2, \Height - 2, \ThemeData\CornerRadius, \CornerType)
				VectorSourceColor(\ThemeData\LineColor[#Cold])
				StrokePath(2, #PB_Path_Preserve)
			Else
				AddPathRoundedBox(\OriginX, \OriginY, \Width, \Height, \ThemeData\CornerRadius, \CornerType)
			EndIf
			
			VectorSourceColor(\ThemeData\ShadeColor[#Cold])
			ClipPath(#PB_Path_Preserve)
			FillPath()
			
			VectorFont(\TextBlock\FontID, \TextBlock\FontScale)
			
			LastElement(\CharacterData())
			Extent = \CharacterData()\Position - \TextPositionX	; the whole string's width: a paragraph narrower than this WRAPS, and the tail goes to a second line nobody can see
			
			VectorSourceColor(\ThemeData\TextColor[#Cold])
			MovePathCursor(\TextPositionX + \AlignmentOffset + \OriginX, \TextPositionY + \OriginY)
			DrawVectorParagraph(\String, \Width + Extent, \Height)	; wide enough for all of it wherever it is scrolled to; the clip keeps it in the box
			
			If \SelectionPosition > -1 And \Focus
				SelectElement(\CharacterData(), \SelectionPosition)
				Position = \CharacterData()\Position + \AlignmentOffset + \OriginX
				
				If \SelectionLength < 0
					For Loop = -1 To \SelectionLength Step -1
						PreviousElement(\CharacterData())
						Size + \CharacterData()\Width
						Text = \CharacterData()\Char + Text
					Next
					Position - Size
				Else
					Size = \CharacterData()\Width
					Text = \CharacterData()\Char
					
					For Loop = 2 To \SelectionLength
						NextElement(\CharacterData())
						Size + \CharacterData()\Width
						Text + \CharacterData()\Char
					Next
				EndIf
				
				AddPathBox(Position, \OriginY + \TextPositionY + 1, Size, \CaretHeight)
				VectorSourceColor(SetAlpha($F29B4F, 255))
				FillPath()
				
				VectorSourceColor(\ThemeData\TextColor[#Cold])
				MovePathCursor(Position, \OriginY + \TextPositionY)
				DrawVectorParagraph(Text, \Width + Extent, \Height)	; the selected run must not wrap either
			EndIf
			
		EndWith
	EndProcedure
	
	Procedure String_CaretRedraw(*GadgetData.StringData, Timer)
		With *GadgetData
			HideGadget(\Caret, \CaretVisible)
			\CaretVisible = Bool(Not \CaretVisible)
		EndWith
	EndProcedure
	
	Procedure String_RemoveSelection(*GadgetData.StringData)
		Protected Size.d, Loop
		
		With *GadgetData
			If \SelectionLength < 0
				\CaretPosition = \SelectionPosition + \SelectionLength
				SelectElement(\CharacterData(), \CaretPosition)
				\SelectionLength = Abs(\SelectionLength)
			Else
				\CaretPosition = \SelectionPosition
				SelectElement(\CharacterData(), \SelectionPosition)
			EndIf
			
			\String = Left(\String, \CaretPosition) + Right(\String, Len(\String) - (\CaretPosition + \SelectionLength))
			
			For Loop = 1 To \SelectionLength
				Size + \CharacterData()\Width
				DeleteElement(\CharacterData())
				NextElement(\CharacterData())
				\CharacterData()\Position - Size
			Next
			
			While NextElement(\CharacterData())
				\CharacterData()\Position - Size
			Wend
			
			LastElement(\CharacterData())	; the loop above walked the cursor off the end
			String_AlignOffset(*GadgetData, \CharacterData()\Position)
			
			\SelectionLength = 0
			\SelectionPosition = -1
		EndWith
	EndProcedure
	
	Macro String_PostChange()	; an inline editor's keystrokes are not its host's Change: the host reports the commit
		If Not *GadgetData\MetaGadget
			PostEvent(#PB_Event_Gadget, *GadgetData\ParentWindow, *GadgetData\Gadget, #PB_EventType_Change)
		EndIf
	EndMacro
	
	Procedure String_DeleteAt(*GadgetData.StringData)	; the character after the caret
		Protected Size.d
		
		With *GadgetData
			SelectElement(\CharacterData(), \CaretPosition)
			Size = \CharacterData()\Width
			DeleteElement(\CharacterData())
			While NextElement(\CharacterData())
				\CharacterData()\Position - Size
			Wend
			\String = Left(\String, \CaretPosition) + Right(\String, Len(\String) - \CaretPosition - 1)
		EndWith
	EndProcedure
	
	Procedure String_EventHandler(*GadgetData.StringData, *Event.Event)
		Protected Size.d, Selection, Modifiers, Text.s, Redraw, Edited
		
		With *GadgetData
			Select *Event\EventType
				Case #Input ;{
					If *Event\Param < 32 Or *Event\Param = 127	; Ctrl+Backspace is the one control chord the canvas also reports as Input (DEL)
						ProcedureReturn #False
					EndIf
					
					If \SelectionPosition > -1
						String_RemoveSelection(*GadgetData.StringData)
					EndIf
					
					If \CaretPosition = 0
						FirstElement(\CharacterData())
						Size = \CharacterData()\Position
						InsertElement(\CharacterData())
					Else
						SelectElement(\CharacterData(), \CaretPosition - 1)
						Size = \CharacterData()\Position + \CharacterData()\Width
						AddElement(\CharacterData())
					EndIf
					
					\CharacterData()\Char = Chr(*Event\Param)
					\CharacterData()\Position = Size
					StartCanvasVectorDrawing(\Gadget)
					VectorFont(\TextBlock\FontID, \TextBlock\FontScale)
					
					\CharacterData()\Width = VectorTextWidth(\CharacterData()\Char)
					StopVectorDrawing()
					
					Size = \CharacterData()\Width
					
					While NextElement(\CharacterData())
						\CharacterData()\Position + Size
					Wend
					
					\String = Left(\String, \CaretPosition) + Chr(*Event\Param) + Right(\String, Len(\String) - \CaretPosition)
					Redraw = #True
					
					\CaretPosition + 1
					String_PlaceCaret(*GadgetData)
					String_ShowCaret(*GadgetData)
					
					String_PostChange()
					;}
				Case #LeftButtonDown ;{
					\CaretPosition = String_HitTest(*GadgetData, *Event\MouseX)
					String_PlaceCaret(*GadgetData)
					String_ShowCaret(*GadgetData)
					\Selecting = #True
					\SelectionLength = 0
					\SelectionPosition = -1
					Redraw = #True
					;}
				Case #LeftButtonUp ;{
					\Selecting = #False
					;}
				Case #KeyDown ;{
					Select *Event\Param
						Case #PB_Shortcut_Left ;{
							If \CaretPosition > 0
								Modifiers = GetGadgetAttribute(\Gadget, #PB_Canvas_Modifiers)
								If Modifiers & #PB_Canvas_Shift
									If \SelectionPosition > -1
										\SelectionLength -1
										If \SelectionLength = 0
											\SelectionPosition = -1
										EndIf
									Else
										\SelectionPosition = \CaretPosition
										\SelectionLength = -1
									EndIf
									Redraw = #True
								ElseIf \SelectionPosition > -1
									\SelectionPosition = -1
									\SelectionLength = 0
									Redraw = #True
								EndIf
								
								\CaretPosition - 1
								Redraw = Bool(String_PlaceCaret(*GadgetData) Or Redraw)
								String_ShowCaret(*GadgetData)
							Else
								If \SelectionPosition > -1 And Not (GetGadgetAttribute(\Gadget, #PB_Canvas_Modifiers) & #PB_Canvas_Shift)
									\SelectionPosition = -1
									\SelectionLength = 0
									Redraw = #True
								EndIf
							EndIf
							;}
						Case #PB_Shortcut_Right ;{
							If \CaretPosition < ListSize(\CharacterData()) And SelectElement(\CharacterData(), \CaretPosition + 1)
								Modifiers = GetGadgetAttribute(\Gadget, #PB_Canvas_Modifiers)
								If Modifiers & #PB_Canvas_Shift
									If \SelectionPosition > -1
										\SelectionLength +1
										If \SelectionLength = 0
											\SelectionPosition = -1
										EndIf
									Else
										\SelectionPosition = \CaretPosition
										\SelectionLength = 1
									EndIf
									Redraw = #True
									SelectElement(\CharacterData(), \CaretPosition + 1)
								ElseIf \SelectionPosition > -1
									\SelectionPosition = -1
									\SelectionLength = 0
									Redraw = #True
									SelectElement(\CharacterData(), \CaretPosition + 1)
								EndIf
								
								\CaretPosition + 1
								Redraw = Bool(String_PlaceCaret(*GadgetData) Or Redraw)	; …a scroll is a repaint
								String_ShowCaret(*GadgetData)
							Else
								If \SelectionPosition > -1 And Not (GetGadgetAttribute(\Gadget, #PB_Canvas_Modifiers) & #PB_Canvas_Shift)
									\SelectionPosition = -1
									\SelectionLength = 0
									Redraw = #True
								EndIf
							EndIf
							;}
						Case #PB_Shortcut_Delete, #PB_Shortcut_Back ;{
							Edited = #True
							If \SelectionPosition > -1
								String_RemoveSelection(*GadgetData)
							ElseIf *Event\Param = #PB_Shortcut_Back And \CaretPosition
								\CaretPosition - 1
								String_DeleteAt(*GadgetData)
							ElseIf *Event\Param = #PB_Shortcut_Delete And \CaretPosition < ListSize(\CharacterData()) - 1
								String_DeleteAt(*GadgetData)
							Else
								Edited = #False
							EndIf
							
							If Edited
								String_PlaceCaret(*GadgetData)
								String_ShowCaret(*GadgetData)
								Redraw = #True
								String_PostChange()
							EndIf
							;}
						Case #PB_Shortcut_V ;{
							If GetGadgetAttribute(\Gadget, #PB_Canvas_Modifiers) & #Modifier_Shortcut 
								Text = RemoveString(RemoveString(GetClipboardText(), #CR$), #LF$)
								If Text <> ""
									If \SelectionPosition > -1
										String_RemoveSelection(*GadgetData)
									EndIf
									
									\String = Left(\String, \CaretPosition) + Text + Right(\String, Len(\String) - \CaretPosition)
									\CaretPosition + Len(Text)
									String_ProcessString(*GadgetData)
									
									String_PlaceCaret(*GadgetData)
									String_ShowCaret(*GadgetData)
									Redraw = #True
									
									String_PostChange()
								EndIf
							EndIf
							;}
						Case #PB_Shortcut_C ;{
							If GetGadgetAttribute(\Gadget, #PB_Canvas_Modifiers) & #Modifier_Shortcut And \SelectionPosition > -1
								SetClipboardText(Mid(\String, Min(\SelectionPosition, \SelectionPosition + \SelectionLength) + 1, Abs(\SelectionLength)))	; a copy reads; the caret and the selection stay exactly as they were
							EndIf
							;}
						Case #PB_Shortcut_X ;{
							If GetGadgetAttribute(\Gadget, #PB_Canvas_Modifiers) & #Modifier_Shortcut And \SelectionPosition > -1
								SetClipboardText(Mid(\String, Min(\SelectionPosition, \SelectionPosition + \SelectionLength) + 1, Abs(\SelectionLength)))
								String_ShowCaret(*GadgetData)
								String_RemoveSelection(*GadgetData.StringData)
								String_PlaceCaret(*GadgetData)
								
								Redraw = #True
								
								String_PostChange()
							EndIf
							;}
						Case #PB_Shortcut_A ;{
							If GetGadgetAttribute(\Gadget, #PB_Canvas_Modifiers) & #Modifier_Shortcut
								\CaretPosition = ListSize(\CharacterData()) - 1
								\SelectionLength = \CaretPosition
								\SelectionPosition = Bool(\SelectionLength = 0) * -1
								
								String_PlaceCaret(*GadgetData)
								String_ShowCaret(*GadgetData)
								Redraw = #True
							EndIf
							;}
						Case #PB_Shortcut_Home ;{
							Redraw = String_MoveCaret(*GadgetData, 0, GetGadgetAttribute(\Gadget, #PB_Canvas_Modifiers) & #PB_Canvas_Shift)
							;}
						Case #PB_Shortcut_End ;{
							Redraw = String_MoveCaret(*GadgetData, ListSize(\CharacterData()) - 1, GetGadgetAttribute(\Gadget, #PB_Canvas_Modifiers) & #PB_Canvas_Shift)
							;}
						Case #PB_Shortcut_Return ;{
							PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_ForcefulChange)
							;}
					EndSelect
					;}
				Case #Focus ;{
					\Focus = #True
					
					ResizeGadget(\Caret, #PB_Ignore, \OriginY + \TextPositionY + 1, #PB_Ignore, #PB_Ignore)
					Redraw = Bool(String_PlaceCaret(*GadgetData) Or Redraw)
					String_ShowCaret(*GadgetData)
					
					If \SelectionPosition > -1
						Redraw = #True
					EndIf
					;}
				Case #LostFocus ;{
					RemoveGadgetTimer(\Timer)
					\Timer = 0
					If \CaretVisible
						HideGadget(\Caret, #True)
						\CaretVisible = #False
					EndIf
					
					\Focus = #False
					\Selecting = #False
					
					If \SelectionPosition > -1
						Redraw = #True
					EndIf
					;}
				Case #MouseMove ;{
					If \Selecting
						Selection = String_HitTest(*GadgetData, *Event\MouseX)
						
						If Selection <> \CaretPosition
							If \SelectionPosition = -1
								\SelectionPosition = \CaretPosition
							EndIf
							
							\CaretPosition = Selection
							\SelectionLength = \CaretPosition - \SelectionPosition
							
							If \SelectionLength = 0
								\SelectionPosition = -1
							EndIf
							
							String_PlaceCaret(*GadgetData)
							String_ShowCaret(*GadgetData)
							
							Redraw = #True
						EndIf
					EndIf
					;}
				Case #MouseEnter ;{
					\OriginalVT\SetGadgetAttribute(\this, #PB_Canvas_Cursor, #PB_Cursor_IBeam)
					;}
				Case #MouseLeave ;{
					\OriginalVT\SetGadgetAttribute(\this, #PB_Canvas_Cursor, #PB_Cursor_Default)
					;}
			EndSelect
			
			If Redraw
				RedrawObject()
			EndIf
		EndWith
		
		ProcedureReturn Redraw
	EndProcedure
	
	; Getters
	Procedure.s String_GetText(*this.PB_Gadget)
		Protected *GadgetData.StringData = *this\vt
		ProcedureReturn *GadgetData\String
	EndProcedure
	
	Procedure String_GetAttribute(*this.PB_Gadget, Attribute)
		Protected *GadgetData.StringData = *this\vt, Result
		
		With *GadgetData
			Select Attribute
				Case #Attribute_TextSelectionPosition
					Result =  \SelectionPosition
					
				Case #Attribute_TextSelectionLength
					Result = \SelectionLength
					
				Case #Attribute_TextCaretPosition
					Result = \CaretPosition
					
				Default
					Result = Default_GetAttribute(*this.PB_Gadget, Attribute)
			EndSelect
		EndWith
		
		ProcedureReturn Result
	EndProcedure
	
	; Setters
	Procedure String_SetText(*this.PB_Gadget, *Text)
		Protected *GadgetData.StringData = *this\vt, Text.s = PeekGadgetText(*Text)
		
		With *GadgetData
			\String = Text
			\SelectionLength = 0
			\SelectionPosition = -1
			\CaretPosition = Len(\String)
			String_ProcessString(*GadgetData)
			
			If \Focus
				String_PlaceCaret(*GadgetData)	; someone is typing: keep the caret in view
				String_ShowCaret(*GadgetData)
			Else
				String_PlaceCaret(*GadgetData, 0)
			EndIf
			RedrawObject()	; after the placement, which may have scrolled the text
		EndWith
		
	EndProcedure
	
	Procedure String_SetFont_Meta(*GadgetData.StringData, FontID)
		*GadgetData\TextBlock\FontID = FontID
		String_Relayout(*GadgetData)
	EndProcedure
	
	Procedure String_SetFont(*this.PB_Gadget, FontID)
		Protected *GadgetData.StringData = *this\vt
		
		String_SetFont_Meta(*GadgetData, FontID)
		RedrawObject()
	EndProcedure
	
	Procedure String_ResizeGadget(*this.PB_Gadget, x.l, y.l, Width.l, Height.l)
		Protected *GadgetData.StringData = *this\vt
		
		*this\VT = *GadgetData\OriginalVT
		ResizeGadget(*GadgetData\Gadget, x, y, Width, Height)
		*this\VT = *GadgetData
		
		*GadgetData\Width = GadgetWidth(*GadgetData\Gadget)
		*GadgetData\Height = GadgetHeight(*GadgetData\Gadget)
		String_Relayout(*GadgetData)
		RedrawObject()
	EndProcedure
	
	Procedure String_SetAttribute(*this.PB_Gadget, Attribute.l, Value)
		Protected *GadgetData.StringData = *this\vt
		
		With *GadgetData
			Select Attribute
				Case #Attribute_TextHorizontalAlignment
					\TextBlock\HAlign = Value
				Case #Attribute_Border
					\Border = Value
				Case #Attribute_TextScale
					\TextBlock\FontScale = Value
				Default
					ProcedureReturn Default_SetAttribute(*this, Attribute, Value)
			EndSelect
			
			String_Relayout(*GadgetData)
			RedrawObject()
		EndWith
	EndProcedure
	
	Procedure String_SetColor(*this.PB_Gadget, ColorType.l, Color)
		Protected *GadgetData.StringData = *this\vt
		
		Default_SetColor(*this, ColorType, Color)
		String_CaretColor(*GadgetData)
	EndProcedure
	
	Procedure StringSetSelection_Meta(*GadgetData.StringData, Position, Length)
		With *GadgetData
			Position = Clamp(Position, 0, Len(\String))
			Length = Clamp(Position + Length, 0, Len(\String)) - Position	; a negative length selects backwards from Position
			\SelectionLength = Length
			\SelectionPosition = Position
			If Length = 0
				\SelectionPosition = -1
			EndIf
			\CaretPosition = Position + Length
			
			String_PlaceCaret(*GadgetData, Position)
			String_ShowCaret(*GadgetData)
			
			RedrawObject()
		EndWith
	EndProcedure
	
	Procedure StringSetSelection(Gadget, Position, Length)
		Protected *this.PB_Gadget = IsGadget(Gadget)
		
		If *this = 0 Or FindMapElement(GadgetHandler(), Str(GadgetID(Gadget))) = 0
			ProcedureReturn	; not one of ours: in AccessibilityMode its vt is PB's
		EndIf
		
		StringSetSelection_Meta(*this\vt, Position, Length)
	EndProcedure
	
	
	Procedure String_Meta(*GadgetData.StringData, *ThemeData, Gadget, x, y, Width, Height, Text.s, Flags)
		*GadgetData\ThemeData = *ThemeData
		InitializeObject(String)
		
		With *GadgetData
			
			StartCanvasVectorDrawing(\Gadget)
			VectorFont(\TextBlock\FontID, \TextBlock\FontScale)
			\CaretHeight = Ceil( VectorTextHeight("Oh!"))
			
			StopVectorDrawing()
			\TextPositionX = BorderMargin * Bool(\TextBlock\HAlign = #HAlignLeft)	; origin-relative, see String_Relayout
			\TextPositionY = Round((\Height - \CaretHeight) * 0.5, #PB_Round_Nearest) - 1
			\String = Text
			\SelectionPosition = -1
			
			If \Caret = 0
				\Caret = ContainerGadget(#PB_Any, \OriginX + \TextPositionX, \OriginY + \TextPositionY + 1, 1, \CaretHeight)
				CloseGadgetList()
				String_CaretColor(*GadgetData)
			EndIf
			
			If Flags & #Gadget_Meta
				AddElement(\CharacterData())
				\CharacterData()\Position = \TextPositionX
			Else
				String_ProcessString(*GadgetData)
			EndIf
			
			HideGadget(\Caret, #True)
			
			\VT\GetGadgetText = @String_GetText()
			\VT\GetGadgetAttribute = @String_GetAttribute()
			\VT\SetGadgetText = @String_SetText()
			\VT\SetGadgetFont = @String_SetFont()
			\VT\SetGadgetAttribute = @String_SetAttribute()
			\VT\SetGadgetColor = @String_SetColor()
			\VT\ResizeGadget = @String_ResizeGadget()
			
			String_SupportedEvents()
			*GadgetData\SupportedEvent[#MouseEnter] = #True
			*GadgetData\SupportedEvent[#MouseLeave] = #True
			
		EndWith
	EndProcedure
	
	Procedure String(Gadget, x, y, Width, Height, Text.s, Flags = #Default)
		Protected Result, *this.PB_Gadget, *GadgetData.StringData, *ThemeData
		
		If AccessibilityMode
			Result = StringGadget(Gadget, x, y, Width, Height, Text, Bool(Not Flags & #Border) * #PB_String_BorderLess)
		Else
			Result = CanvasGadget(Gadget, x, y, Width, Height, #PB_Canvas_Keyboard | #PB_Canvas_Container)
			
			If Result
				CreateGadgetObject(StringData)
				String_Meta(*GadgetData, *ThemeData, Gadget, x, y, Width, Height, Text.s, Flags)
				SetProp_(GadgetID(Gadget), "UITK_KeepKeys", 1)	; A text field: its letters
																; never bubble to the window as shortcuts (ContainerChild_Handler)
				
				CloseGadgetList()
				
				RedrawObject()
			EndIf
		EndIf
		
		ProcedureReturn Result
	EndProcedure
	;}
	
	Procedure InlineEditor_Create(*Host.GadgetData, *ThemeData.Theme, Width, Height, Flags)
		Protected *String.StringData, *StringThemeData.Theme = AllocateMemory(SizeOf(Theme))
		
		CopyMemory(*ThemeData, *StringThemeData, SizeOf(Theme))
		*StringThemeData\CornerRadius = 0
		*StringThemeData\ShadeColor[#Cold] = *ThemeData\ShadeColor[#Hot]
		AllocateStructureX(*String, StringData)
		String_Meta(*String, *StringThemeData, *Host\Gadget, 0, 0, Width, Height, "", Flags | #Gadget_Meta)
		
		ProcedureReturn *String
	EndProcedure
	
	Procedure ReorderGhost_Create(*Window.Integer, *Canvas.Integer, Width, Height, CanvasFlags, PropName.s, *Owner, *Handler, EventType)
		Protected GadgetList = UseGadgetList(0)
		
		*Window\i = OpenWindow(#PB_Any, 0, 0, Width, Height, "", #PB_Window_Invisible | #PB_Window_BorderLess, WindowID(CurrentWindow()))
		*Canvas\i = CanvasGadget(#PB_Any, 0, 0, Width, Height, CanvasFlags)
		SetProp_(GadgetID(*Canvas\i), PropName, *Owner)
		BindGadgetEvent(*Canvas\i, *Handler, EventType)
		SetWindowLongPtr_(WindowID(*Window\i), #GWL_EXSTYLE, GetWindowLongPtr_(WindowID(*Window\i), #GWL_EXSTYLE) | #WS_EX_LAYERED)
		SetLayeredWindowAttributes_(WindowID(*Window\i), 0, 128, #LWA_ALPHA)
		UseGadgetList(GadgetList)
	EndProcedure
	
	Procedure InlineEditor_Free(*String.StringData)
		If *String
			RemoveGadgetTimers(*String)
			FreeMemory(*String\ThemeData)
			FreeStructureX(*String)
		EndIf
	EndProcedure
	
	;{ ScrollBar
	Structure ScrollBarData Extends GadgetData
		Min.l
		Max.l
		PageLength.l
		Vertical.b
		Position.l
		BarSize.l
		Thickness.l
		Drag.b
		DragOffset.l
		ScrollStep.l
		Background.b
	EndStructure
	
	Procedure ScrollBar_Redraw(*GadgetData.ScrollBarData)
		Protected Radius.f, Point, Width, Height, Pos
		
		With *GadgetData
			If \Background
				VectorSourceColor(\ThemeData\ShadeColor[#Cold])
			Else
				VectorSourceColor(0)
			EndIf
			
			If \MouseState
				Radius = \Thickness * 0.5
				AddPathCircle(\OriginX + Radius, \OriginY + Radius, Radius, 0, 360, #PB_Path_Default)
				
				If \Vertical
					AddPathBox(- \Thickness, 0, \Width, \Height - \Thickness, #PB_Path_Relative)
					AddPathCircle(\OriginX + Radius, \OriginY + \Height - Radius, Radius, 0, 360, #PB_Path_Default)
					FillPath(#PB_Path_Winding)
					
					VectorSourceColor(\ThemeData\FrontColor[\MouseState])
					
					If \BarSize >= 0
						AddPathCircle(\OriginX + Radius, \OriginY + Radius + \Position, Radius, 0, 360, #PB_Path_Default)
						AddPathBox(- \Thickness, 0, \Width, \BarSize, #PB_Path_Relative)
						AddPathCircle(\OriginX + Radius, \OriginY + Radius + \BarSize + \Position, Radius, 0, 360, #PB_Path_Default)
						
						FillPath(#PB_Path_Winding)
					EndIf
				Else
					AddPathBox(- Radius, - Radius, \Width - \Thickness, \Height, #PB_Path_Relative)
					AddPathCircle(\OriginX + \Width - Radius, \OriginY + Radius, Radius, 0, 360, #PB_Path_Default)
					FillPath(#PB_Path_Winding)
					
					If \BarSize >= 0
						VectorSourceColor(\ThemeData\FrontColor[\MouseState])
						
						AddPathCircle(\OriginX + Radius + \Position, \OriginY + Radius, Radius, 0, 360, #PB_Path_Default)
						AddPathBox(- Radius, - Radius, \BarSize, \Height, #PB_Path_Relative)
						AddPathCircle(\OriginX + Radius + \Position + \BarSize, \OriginY + Radius, Radius, 0, 360, #PB_Path_Default)
						
						FillPath(#PB_Path_Winding)
					EndIf
				EndIf
			Else
				Radius = \Thickness * 0.25
				
				If \Vertical
					Width = Radius * 2
					Pos = Round(\OriginX + \Width - Radius, #PB_Round_Down)
					AddPathCircle(Pos, \OriginY + Radius, Radius, 0, 360, #PB_Path_Default)
					AddPathBox(- Width, 0, Width, \Height - Width, #PB_Path_Relative)
					AddPathCircle(Pos, \OriginY + \Height - Radius, Radius, 0, 360, #PB_Path_Default)
					FillPath(#PB_Path_Winding)
					
					VectorSourceColor(\ThemeData\FrontColor[\MouseState])
					
					If \BarSize >= 0
						AddPathCircle(Pos, \OriginY + Radius + \Position, Radius, 0, 360, #PB_Path_Default)
						AddPathBox(- Width, 0, Width, \BarSize + \Thickness * 0.5, #PB_Path_Relative)
						AddPathCircle(Pos, \OriginY + Radius + \BarSize + \Position + \Thickness * 0.5, Radius, 0, 360, #PB_Path_Default)
						
						FillPath(#PB_Path_Winding)
					EndIf
				Else
					Height = Radius * 2
					Pos = Round(\OriginY + \Height - Radius, #PB_Round_Down)
					AddPathCircle(\OriginX + Radius, Pos, Radius, 0, 360, #PB_Path_Default)
					AddPathBox(- Radius, - Radius, \Width - Width, Height, #PB_Path_Relative)
					AddPathCircle(\OriginX + \Width - Radius, Pos, Radius, 0, 360, #PB_Path_Default)
					FillPath(#PB_Path_Winding)
					
					VectorSourceColor(\ThemeData\FrontColor[\MouseState])
					
					If \BarSize >= 0
						AddPathCircle(\OriginX + Radius + \Position, Pos, Radius, 0, 360, #PB_Path_Default)
						AddPathBox(- Radius, - Radius, \BarSize + \Thickness * 0.5, Height, #PB_Path_Relative)
						AddPathCircle(\OriginX + Radius + \Position + \BarSize + \Thickness * 0.5, Pos, Radius, 0, 360, #PB_Path_Default)
						
						FillPath(#PB_Path_Winding)
					EndIf
				EndIf
				
			EndIf
			
			
		EndWith
	EndProcedure
	
	Procedure ScrollBar_Layout(*GadgetData.ScrollBarData)
		Protected Length
		
		With *GadgetData
			If \Vertical
				Length = \Height
			Else
				Length = \Width
			EndIf
			
			If \PageLength >= \Max - \Min
				\BarSize = -1
			Else
				\BarSize = Clamp(Round(\PageLength / (\Max - \Min) * Length, #PB_Round_Nearest) - \Thickness, 0, Length - \Thickness)
			EndIf
			
			\State = Clamp(\State, \Min, Max(\Max - \PageLength, \Min))
			If \Max > \Min
				\Position = Round((\State - \Min) / (\Max - \Min) * Length, #PB_Round_Nearest)
			Else
				\Position = 0
			EndIf
		EndWith
	EndProcedure
	
	Procedure ScrollBar_EventHandler(*GadgetData.ScrollBarData, *Event.Event)
		Protected Redraw, Mouse, Length, Position
		
		With *GadgetData
			Select *Event\EventType
				Case #MouseMove ;{
					If \Drag
						If \Vertical
							Mouse = *Event\MouseY - \OriginY
							Length = \Height - \BarSize - \Thickness
						Else
							Mouse = *Event\MouseX - \OriginX
							Length = \Width - \BarSize - \Thickness
						EndIf
						
						Position = Clamp(Mouse - \DragOffset, 0, Length)
						
						If Position <> \Position And Length > 0
							\Position = Position
							\State = \Min + Round(Position / Length * (\Max - \Min - \PageLength), #PB_Round_Down)
							Redraw = #True
							If \Gadget > -1
								PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
							EndIf
						EndIf
					Else
						If \Vertical
							Mouse = *Event\MouseY - \OriginY
						Else
							Mouse = *Event\MouseX - \OriginX
						EndIf
						
						If Mouse >= \Position And Mouse < \Position + \BarSize + \Thickness
							If \MouseState = #Cold
								\MouseState = #Warm
								Redraw = #True
							EndIf
						ElseIf \MouseState = #Warm
							\MouseState = #Cold
							Redraw = #True
						EndIf
					EndIf
					;}
				Case #MouseLeave ;{
					If \MouseState
						\MouseState = #Cold
						Redraw = #True
					EndIf
					;}
				Case #LeftButtonDown ;{
					If \BarSize >= 0
						If \Vertical
							Mouse = *Event\MouseY - \OriginY
						Else
							Mouse = *Event\MouseX - \OriginX
						EndIf
						
						If \MouseState
							\Drag = #True
							\DragOffset = Mouse - \Position
						Else
							If Mouse > \Position
								\State = Min(\State + \PageLength, \Max - \PageLength)
								Redraw = #True
							Else
								\State = Max(\State - \PageLength, \Min)
								Redraw = #True
							EndIf
							
							If \Gadget > -1
								PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
							EndIf
							ScrollBar_Layout(*GadgetData)
						EndIf
					EndIf
					;}
				Case #LeftButtonUp ;{
					\Drag = #False
					;}
				Case #MouseWheel ;{
					Position = Clamp(\State - *Event\Param * \ScrollStep, \Min, Max(\Max - \PageLength, \Min))
					If Position <> \State
						\State = Position
						ScrollBar_Layout(*GadgetData)
						If \Gadget > -1
							PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
						EndIf
						Redraw = #True
					EndIf
					;}
			EndSelect
			
			If Redraw
				RedrawObject()
			EndIf
			
		EndWith
		
		ProcedureReturn Redraw
	EndProcedure
	
	Procedure ScrollBar_GetAttribute(*This.PB_Gadget, Attribute.l)
		Protected *GadgetData.ScrollBarData = *this\vt, Result
		
		Select Attribute
			Case #ScrollBar_Minimum, #PB_ScrollBar_Minimum
				Result = *GadgetData\Min
			Case #ScrollBar_Maximum, #PB_ScrollBar_Maximum
				Result = *GadgetData\Max - 1	; PB's maximum is inclusive, the internal one is not
			Case #ScrollBar_PageLength, #PB_ScrollBar_PageLength
				Result = *GadgetData\PageLength
			Case #ScrollBar_ScrollStep
				Result = *GadgetData\ScrollStep
			Default
				Result = Default_GetAttribute(*This, Attribute)
		EndSelect
		
		ProcedureReturn Result
	EndProcedure
	
	Procedure ScrollBar_SetAttribute_Meta(*GadgetData.ScrollBarData, Attribute, Value)
		With *GadgetData
			Select Attribute
				Case #ScrollBar_Minimum, #PB_ScrollBar_Minimum ;{
					If Value < \Max
						\Min = Value
						ScrollBar_Layout(*GadgetData)
						RedrawObject()
					EndIf
					;}
				Case #ScrollBar_Maximum, #PB_ScrollBar_Maximum ;{
					If Value > \Min
						\Max = Value
						ScrollBar_Layout(*GadgetData)
						RedrawObject()
					EndIf
					;}
				Case #ScrollBar_PageLength, #PB_ScrollBar_PageLength ;{
					\PageLength = Value
					ScrollBar_Layout(*GadgetData)
					RedrawObject()
					;}
				Case #ScrollBar_ScrollStep
					\ScrollStep = Value
				Default	
					Default_SetAttribute(IsGadget(\Gadget), Attribute, Value)
			EndSelect
		EndWith
	EndProcedure
	
	Procedure ScrollBar_SetAttribute(*This.PB_Gadget, Attribute.l, Value)
		If Attribute = #ScrollBar_Maximum Or Attribute = #PB_ScrollBar_Maximum
			Value + 1
		EndIf
		ScrollBar_SetAttribute_Meta(*this\vt, Attribute, Value)
	EndProcedure
	
	Procedure ScrollBar_SetState_Meta(*GadgetData.ScrollBarData, State)
		With *GadgetData
			State = Clamp(State, \Min, Max(\Max - \PageLength, \Min))	; a bar that cannot scroll rests at Min, never below it
			If State <> \State
				\State = State
				ScrollBar_Layout(*GadgetData)
				RedrawObject()
			EndIf
		EndWith
	EndProcedure
	
	Procedure ScrollBar_SetState(*this.PB_Gadget, State)
		ScrollBar_SetState_Meta(*this\vt, State)
	EndProcedure
	
	Procedure ScrollBar_ResizeMeta(*GadgetData.ScrollBarData, X, Y, Width, Height)
		With *GadgetData
			\Width = Width
			\Height = Height
			\OriginX = X
			\OriginY = Y
			
			If \Vertical
				\Thickness = \Width
			Else
				\Thickness = \Height
			EndIf
			ScrollBar_Layout(*GadgetData)
			
			RedrawObject()
		EndWith
	EndProcedure
	
	Procedure ScrollBar_Resize(*This.PB_Gadget, x.l, y.l, Width.l, Height.l)
		Protected *GadgetData.ScrollBarData = *this\vt
		
		*this\VT = *GadgetData\OriginalVT
		ResizeGadget(*GadgetData\Gadget, x, y, Width, Height)
		*this\VT = *GadgetData
		
		ScrollBar_ResizeMeta(*GadgetData, 0, 0, GadgetWidth(*GadgetData\Gadget), GadgetHeight(*GadgetData\Gadget))
	EndProcedure
	
	Procedure ScrollBar_Meta(*GadgetData.ScrollBarData, *ThemeData, Gadget, x, y, Width, Height, Min, Max, PageLength, Flags)
		*GadgetData\ThemeData = *ThemeData
		InitializeObject(ScrollBar)
		
		With *GadgetData
			\Max = Max
			\Min = Min
			\PageLength = PageLength
			
			\State = Min
			If Flags & #Gadget_Vertical
				\Vertical = #True
				\Thickness = \Width
			Else
				\Thickness = \Height
			EndIf
			ScrollBar_Layout(*GadgetData)
			
			\ScrollStep = 3
			
			\VT\GetGadgetAttribute = @ScrollBar_GetAttribute()
			\VT\SetGadgetAttribute = @ScrollBar_SetAttribute()
			\VT\SetGadgetState = @ScrollBar_SetState()
			\VT\ResizeGadget = @ScrollBar_Resize()
			
			; Enable only the needed events
			\SupportedEvent[#MouseWheel] = #True
			\SupportedEvent[#MouseLeave] = #True
			\SupportedEvent[#MouseMove] = #True
			\SupportedEvent[#LeftButtonDown] = #True
			\SupportedEvent[#LeftButtonUp] = #True
		EndWith
		
		ProcedureReturn *GadgetData
	EndProcedure
	
	Procedure ScrollBar(Gadget, x, y, Width, Height, Min, Max, PageLength, Flags = #Default)
		Protected Result, *GadgetData.ScrollBarData, *this.PB_Gadget, *ThemeData
		
		If AccessibilityMode
			Result = ScrollBarGadget(Gadget, x, y, Width, Height, Min, Max, PageLength, Bool(Flags & #Gadget_Vertical) * #PB_ScrollBar_Vertical)
		Else
			Result = CanvasGadget(Gadget, x, y, Width, Height, #PB_Canvas_Keyboard)
			
			If Result
				CreateGadgetObject(ScrollBarData)
				*GadgetData\Background = #True
				ScrollBar_Meta(*GadgetData, *ThemeData, Gadget, x, y, Width, Height, Min, Max + 1, PageLength, Flags)
				
				RedrawObject()
			EndIf
		EndIf
		
		ProcedureReturn Result
	EndProcedure
	;}
	
	;{ Label Gadget
	Structure LabelData Extends GadgetData
	EndStructure
	
	Procedure Label_Redraw(*GadgetData.LabelData)
		With *GadgetData
			VectorSourceColor(\ThemeData\TextColor[#Cold])
			DrawVectorTextBlock(@\TextBlock, \OriginX, \OriginY)
		EndWith
	EndProcedure
	
	Procedure Label_EventHandler(*GadgetData.LabelData, *Event.Event)
	EndProcedure
	
	Procedure Label_Meta(*GadgetData.LabelData, *ThemeData, Gadget, x, y, Width, Height, Text.s, Flags)
		*GadgetData\ThemeData = *ThemeData
		InitializeObject(Label)
		
		With *GadgetData
			\TextBlock\Width = Width
			\TextBlock\Height = Height
			\TextBlock\OriginalText = Text
			
			PrepareVectorTextBlock(@*GadgetData\TextBlock)
			
			UnbindGadgetEvent(*GadgetData\Gadget, *GadgetData\DefaultEventHandler)
			*GadgetData\DefaultEventHandler = 0
		EndWith
	EndProcedure
	
	Procedure Label(Gadget, x, y, Width, Height, Text.s, Flags = #Default)
		Protected Result, *this.PB_Gadget, *GadgetData.LabelData, *ThemeData
		
		If AccessibilityMode
			Result = TextGadget(Gadget, x, y, Width, Height, Text, (Bool(Flags & #HAlignRight) * #PB_Text_Right) |
			                                                       (Bool(Flags & #HAlignCenter) * #PB_Text_Center) |
			                                                       (Bool(Flags & #Border) * #PB_Text_Border))
		Else
			Result = CanvasGadget(Gadget, x, y, Width, Height, #PB_Canvas_Keyboard)
			
			If Result
				CreateGadgetObject(LabelData)
				Label_Meta(*GadgetData, *ThemeData, Gadget, x, y, Width, Height, Text.s, Flags)
				
				RedrawObject()
			EndIf
		EndIf
		
		ProcedureReturn Result
	EndProcedure
	;}
	
	;{ ScrollArea
	#ScrollArea_Bar_Thickness = 7
	
	Structure ScrollAreaData Extends GadgetData
		ScrollArea.i
		VerticalScrollBar.i
		HorizontalScrollBar.i
	EndStructure
	
	Global ScrollBarThickness
	
	Procedure ScrollArea_ScrollBarHandler()
		Protected Gadget = EventGadget(), *GadgetData.ScrollAreaData = GetProp_(GadgetID(Gadget), "UITK_ScrollAreaData")
		
		If Gadget = *GadgetData\HorizontalScrollBar
			SetGadgetAttribute(*GadgetData\ScrollArea, #PB_ScrollArea_X, GetGadgetState(Gadget))
		Else
			SetGadgetAttribute(*GadgetData\ScrollArea, #PB_ScrollArea_Y, GetGadgetState(Gadget))
		EndIf
		
	EndProcedure
	
	Procedure ScrollArea_Handler()
		Protected Gadget, *GadgetData.ScrollAreaData
		
		If EventType() = 0
			Gadget = EventGadget()
			*GadgetData = GetProp_(GadgetID(Gadget), "UITK_ScrollAreaData")
			SetGadgetState(*GadgetData\VerticalScrollBar, GetGadgetAttribute(Gadget, #PB_ScrollArea_Y))
		EndIf
	EndProcedure
	
	Procedure ScrollArea_Resize(*this.PB_Gadget, x.l, y.l, Width.l, Height.l)
		Protected *GadgetData.ScrollAreaData = *this\vt
		
		With *GadgetData
			If Width = #PB_Ignore : Width = \Width : EndIf
			If Height = #PB_Ignore : Height = \Height : EndIf
			
			*this\VT = \OriginalVT
			ResizeGadget(\Gadget, x, y, Width - #ScrollArea_Bar_Thickness, Height - #ScrollArea_Bar_Thickness)	; the container leaves room for the bars, its siblings
			*this\VT = *GadgetData
			
			\Width = Width
			\Height = Height
			x = GadgetX(\Gadget)
			y = GadgetY(\Gadget)
			
			ResizeGadget(\ScrollArea, #PB_Ignore, #PB_Ignore, Width - #ScrollArea_Bar_Thickness + ScrollBarThickness, Height - #ScrollArea_Bar_Thickness + ScrollBarThickness)
			ResizeGadget(\VerticalScrollBar, x + Width - #ScrollArea_Bar_Thickness, y, #PB_Ignore, Height - #ScrollArea_Bar_Thickness)
			ResizeGadget(\HorizontalScrollBar, x, y + Height - #ScrollArea_Bar_Thickness, Width - #ScrollArea_Bar_Thickness, #PB_Ignore)
			SetGadgetAttribute(\VerticalScrollBar, #ScrollBar_PageLength, Height)
			SetGadgetAttribute(\HorizontalScrollBar, #ScrollBar_PageLength, Width)
			SetGadgetAttribute(\ScrollArea, #PB_ScrollArea_X, GetGadgetState(\HorizontalScrollBar))	; a longer page clamps the bars: the content follows
			SetGadgetAttribute(\ScrollArea, #PB_ScrollArea_Y, GetGadgetState(\VerticalScrollBar))
		EndWith
	EndProcedure
	
	Procedure ScrollArea_Free(*this.PB_Gadget)
		Protected *GadgetData.ScrollAreaData = *this\vt
		
		With *GadgetData
			DeleteMapElement(GadgetHandler(), Str(GadgetID(\Gadget)))
			CompilerIf #PB_Compiler_OS = #PB_OS_Linux		; GTK destroys these with their dying parent: freeing one mid-teardown corrupts the child list it walks
				Protected WindowDying, ContainerDying = gtk_widget_in_destruction(GadgetID(\Gadget))
				If IsGadget(\VerticalScrollBar)		; asked of a bar: the container is already unparented when its destroy handler runs
					WindowDying = gtk_widget_in_destruction(gtk_widget_get_toplevel(GadgetID(\VerticalScrollBar)))
				EndIf
			CompilerElse
				Protected WindowDying = #False, ContainerDying = #False
			CompilerEndIf
			If Not WindowDying
				If IsGadget(\VerticalScrollBar) : FreeGadget(\VerticalScrollBar) : EndIf
				If IsGadget(\HorizontalScrollBar) : FreeGadget(\HorizontalScrollBar) : EndIf
			EndIf
			If Not ContainerDying And IsGadget(\ScrollArea)
				FreeGadget(\ScrollArea)
			EndIf
			
			*this\vt = \OriginalVT
			FreeStructureX(\ThemeData)
			FreeStructureX(*GadgetData)
			If *this\vt\FreeGadget		; a GTK container has none
				CallFunctionFast(*this\vt\FreeGadget, *this)
			EndIf
		EndWith
	EndProcedure
	
	Procedure ScrollArea_PBAttribute(Attribute.l)
		Select Attribute
			Case #ScrollArea_InnerWidth  : ProcedureReturn #PB_ScrollArea_InnerWidth
			Case #ScrollArea_InnerHeight : ProcedureReturn #PB_ScrollArea_InnerHeight
			Case #ScrollArea_X           : ProcedureReturn #PB_ScrollArea_X
			Case #ScrollArea_Y           : ProcedureReturn #PB_ScrollArea_Y
			Case #ScrollArea_ScrollStep  : ProcedureReturn #PB_ScrollArea_ScrollStep
			Case #PB_ScrollArea_InnerWidth To #PB_ScrollArea_ScrollStep : ProcedureReturn Attribute
		EndSelect
		
		ProcedureReturn -1
	EndProcedure
	
	Procedure ScrollArea_GetAttribute(*This.PB_Gadget, Attribute.l)
		Protected *GadgetData.ScrollAreaData = *this\vt, Native = ScrollArea_PBAttribute(Attribute)
		
		If Native = -1
			ProcedureReturn Default_GetAttribute(*This, Attribute)
		EndIf
		
		ProcedureReturn GetGadgetAttribute(*GadgetData\ScrollArea, Native)
	EndProcedure
	
	Procedure ScrollArea_SetAttribute(*This.PB_Gadget, Attribute.l, Value)
		Protected *GadgetData.ScrollAreaData = *this\vt, Native = ScrollArea_PBAttribute(Attribute)
		
		With *GadgetData
			If Native = -1
				Default_SetAttribute(IsGadget(\Gadget), Attribute, Value)
				ProcedureReturn
			EndIf
			
			SetGadgetAttribute(\ScrollArea, Native, Value)
			
			Select Native
				Case #PB_ScrollArea_InnerWidth
					SetGadgetAttribute(\HorizontalScrollBar, #ScrollBar_Maximum, Value + #ScrollArea_Bar_Thickness - 1)	; as the constructor: Max - Page is the inner area's range
					
				Case #PB_ScrollArea_InnerHeight
					SetGadgetAttribute(\VerticalScrollBar, #ScrollBar_Maximum, Value + #ScrollArea_Bar_Thickness - 1)
			EndSelect
		EndWith
	EndProcedure
	
	Procedure ScrollArea_SetColor(*This.PB_Gadget, ColorType.l, Color)
		Protected *GadgetData.ScrollAreaData = *this\vt
		
		Default_SetColor(*This, ColorType, Color)
		
		If ColorType = #Color_Parent	; the native inner area paints its own background
			Color = *GadgetData\ThemeData\WindowColor
			SetGadgetColor(*GadgetData\ScrollArea, #PB_Gadget_BackColor, RGB(Red(Color), Green(Color), Blue(Color)))
		EndIf
	EndProcedure
	
	Procedure ScrollArea(Gadget, x, y, Width, Height, ScrollAreaWidth, ScrollAreaHeight, ScrollStep = 0, Flags = #Default)
		Protected Result, *this.PB_Gadget, *GadgetData.ScrollAreaData, *ThemeData.Theme, ScrollBar
		
		If AccessibilityMode
			Result = ScrollAreaGadget(Gadget, x, y, Width, Height, ScrollAreaWidth, ScrollAreaHeight, ScrollStep)
		Else
			Result = ContainerGadget(Gadget, x, y, Width - #ScrollArea_Bar_Thickness, Height - #ScrollArea_Bar_Thickness, #PB_Container_BorderLess)
			
			If Gadget = #PB_Any
				Gadget = Result
			EndIf
			
			If ScrollStep = 0
				ScrollStep = 3
			EndIf
			
			If ScrollBarThickness = 0
				ScrollBar = ScrollBarGadget(#PB_Any, 0, 0, 100, 20, 0, 10, 1)
				ScrollBarThickness = GadgetHeight(ScrollBar, #PB_Gadget_RequiredSize)
				FreeGadget(ScrollBar)
			EndIf
			
			CreateGadgetObject(ScrollAreaData)
			
			With *GadgetData
				\Gadget = Gadget
				\ThemeData = *ThemeData
				
				*GadgetData\ScrollArea = ScrollAreaGadget(#PB_Any, 0, 0, Width - #ScrollArea_Bar_Thickness + ScrollBarThickness, Height - #ScrollArea_Bar_Thickness + ScrollBarThickness, ScrollAreaWidth, ScrollAreaHeight, ScrollStep, #PB_ScrollArea_BorderLess)
				SetProp_(GadgetID(\ScrollArea), "UITK_ScrollAreaData", *GadgetData)
				BindGadgetEvent(\ScrollArea, @ScrollArea_Handler())
				
				SetGadgetColor(\ScrollArea, #PB_Gadget_BackColor, RGB(Red(*GadgetData\ThemeData\WindowColor), Green(*GadgetData\ThemeData\WindowColor), Blue(*GadgetData\ThemeData\WindowColor)))
				SetGadgetColor(\Gadget, #PB_Gadget_BackColor, RGB(Red(*GadgetData\ThemeData\WindowColor), Green(*GadgetData\ThemeData\WindowColor), Blue(*GadgetData\ThemeData\WindowColor)))
				
				CloseGadgetList()
				CloseGadgetList()
				
				\Width = Width
				\Height = Height
				\VerticalScrollBar = ScrollBar(#PB_Any, x + \Width - #ScrollArea_Bar_Thickness, y, #ScrollArea_Bar_Thickness, \Height - #ScrollArea_Bar_Thickness, 0, ScrollAreaHeight + #ScrollArea_Bar_Thickness - 1, \Height, #Gadget_Vertical)
				BindGadgetEvent(\VerticalScrollBar, @ScrollArea_ScrollBarHandler(), #PB_EventType_Change)
				SetProp_(GadgetID(\VerticalScrollBar), "UITK_ScrollAreaData", *GadgetData)
				
				\HorizontalScrollBar = ScrollBar(#PB_Any, x, y + \Height - #ScrollArea_Bar_Thickness, \Width - #ScrollArea_Bar_Thickness, #ScrollArea_Bar_Thickness, 0, ScrollAreaWidth + #ScrollArea_Bar_Thickness - 1, \Width)
				BindGadgetEvent(\HorizontalScrollBar, @ScrollArea_ScrollBarHandler(), #PB_EventType_Change)
				SetProp_(GadgetID(\HorizontalScrollBar), "UITK_ScrollAreaData", *GadgetData)
				
				\VT\GetGadgetAttribute = @ScrollArea_GetAttribute()
				
				\VT\SetGadgetAttribute = @ScrollArea_SetAttribute()
				\VT\SetGadgetColor = @ScrollArea_SetColor()
				
				\VT\ResizeGadget = @ScrollArea_Resize()
				\VT\FreeGadget = @ScrollArea_Free()
				
				OpenGadgetList(\ScrollArea)
			EndWith
		EndIf
		
		ProcedureReturn Result
	EndProcedure
	;}
	
	;{ VerticalList
	#VerticalList_Margin = 3
	#VerticalList_IconWidth = 30
	#VerticalList_ItemHeight = 40
	#VerticalList_ToolbarThickness = 7
	
	Structure VerticalListData Extends GadgetData
		ItemHeight.l
		MaxDisplayedItem.i
		VisibleScrollBar.b
		SortItem.i
		ItemState.i
		
		Drag.i
		DragState.i
		DragOriginX.i
		DragOriginY.i
		
		Reorder.i
		ReorderPosition.i
		ReorderTimer.i
		ReorderDirection.b
		ReorderWindow.i	; We use the same window as drag window? Might add some issues since it's subclassed?
		ReorderCanvas.i
		
		Popup.b	; an internal dropdown: arrows browse without a Change, Return picks
		
		Editable.l
		Editing.b
		EditCursor.b
		*String.StringData
		
		*ItemRedraw.ItemRedraw
		*ScrollBar.ScrollBarData
		
		List Items.VerticalListItem()
	EndStructure
	
	Declare VerticalList_EventHandler(*GadgetData.VerticalListData, *Event.Event)
	
	Procedure VerticalList_DragCanvasHandler()
		Protected Gadget = EventGadget(), *GadgetData.VerticalListData = GetProp_(GadgetID(Gadget), "UITK_VerticalData"), Event.Event
		
		Event\EventType = #MouseWheel
		Event\MouseX =  WindowX(*GadgetData\ReorderWindow) - *GadgetData\DragOriginX
		Event\MouseY =  WindowY(*GadgetData\ReorderWindow) - *GadgetData\DragOriginY
		Event\Param = GetGadgetAttribute(*GadgetData\ReorderCanvas, #PB_Canvas_WheelDelta)
		
		VerticalList_EventHandler(*GadgetData, @Event)
	EndProcedure
	
	Procedure VerticalList_ItemRedraw(*Item.VerticalListItem, X, Y, Width, Height, State, *Theme.Theme)
		If State > #Cold		; hover (Warm) and selection (Hot) shade — otherwise the combo list is hard to read
			AddPathBox(X, Y, Width, Height)
			VectorSourceColor(*Theme\ShadeColor[State])
			FillPath()
			VectorSourceColor(*Theme\TextColor[State])
		EndIf
		
		DrawVectorTextBlock(@*Item\Text, X + #VerticalList_Margin, Y)
		
		If State = #Hot
			MovePathCursor(X + *Item\Text\Width - #VerticalList_IconWidth, Y + (*Item\Text\Height - 14) * 0.5)
			VectorFont(IconFont, 16)
			DrawVectorText(#Glyph_Edit)
		EndIf
	EndProcedure
	
	Procedure VerticalList_Redraw(*GadgetData.VerticalListData)
		Protected Y = *GadgetData\OriginY, Width = *GadgetData\Width - 2 * *GadgetData\Border, Position, ItemCount, State, CurrentItem, Drawn
		
		With *GadgetData
			If \Border
				AddPathRoundedBox(\OriginX + 1, \OriginY + 1, \Width - 2, \Height - 2, \ThemeData\CornerRadius, \CornerType)
				VectorSourceColor(*GadgetData\ThemeData\LineColor[#Cold])
				StrokePath(2, #PB_Path_Preserve)
			Else
				AddPathRoundedBox(\OriginX, \OriginY, \Width, \Height, \ThemeData\CornerRadius, \CornerType)
			EndIf
			
			VectorSourceColor(\ThemeData\ShadeColor[#Cold])
			ClipPath(#PB_Path_Preserve)
			FillPath()
			
			If ListSize(\Items())
				If \VisibleScrollBar
					Position = Floor(\ScrollBar\State / \ItemHeight)
					Y - (\ScrollBar\State % \ItemHeight)
				EndIf
				
				SelectElement(\Items(), Position)
				
				If (\ReorderPosition > - 1) And Position > \ItemState
					NextElement(\Items())
				EndIf
				
				Repeat
					CurrentItem = ListIndex(\Items())
					
					If CurrentItem = \ReorderPosition
						AddPathBox(\Border, Y - 1, 80, 3)
						VectorSourceColor(\ThemeData\TextColor[#Cold])
						FillPath()
						Drawn = #True
					EndIf
					
					If CurrentItem = \State
						If \DragState = #Drag_Active
							Continue
						EndIf
						State = #Hot
					ElseIf CurrentItem = \ItemState
						State = #Warm
					Else
						State = #Cold
					EndIf
					
					VectorSourceColor(\ThemeData\TextColor[State])
					
					TextBlock_Ensure(@\Items()\Text)
					\ItemRedraw(@\Items(), \Border, Y, Width, \ItemHeight, State, \ThemeData)
					If \ItemRedraw <> @VerticalList_ItemRedraw()		; a host painter may have called PB's own VectorFont
						CurrentVectorFont = 0
					EndIf
					
					Y + \ItemHeight
					ItemCount + 1
				Until ItemCount > \MaxDisplayedItem Or (Not NextElement(\Items()))
				
				If CurrentItem + 1 = \ReorderPosition Or (\ReorderPosition = \State + 1 And Drawn = #False)
					AddPathBox(\Border, Y - 2, 80, 3)
					VectorSourceColor(\ThemeData\TextColor[#Cold])
					FillPath()
				EndIf
				
				If \Editing
					SaveVectorState()
					\String\Redraw(\String)
					RestoreVectorState()
				EndIf
				
				If \VisibleScrollBar
					\ScrollBar\Redraw(\ScrollBar)
				EndIf
				
			EndIf
		EndWith
	EndProcedure
	
	Procedure VerticalList_UpdateScrollBar(*GadgetData.VerticalListData)	; a hidden bar is reset: every hit test adds its State
		With *GadgetData
			If ListSize(\Items()) * \ItemHeight > \Height
				\VisibleScrollBar = #True
				ScrollBar_SetAttribute_Meta(\ScrollBar, #ScrollBar_Maximum, ListSize(\Items()) * \ItemHeight)
			Else
				\VisibleScrollBar = #False
				\ScrollBar\State = 0
				\ScrollBar\Position = 0
			EndIf
		EndWith
	EndProcedure
	
	Procedure VerticalList_StateFocus(*GadgetData.VerticalListData)
		Protected Result
		
		With *GadgetData
			If \VisibleScrollBar
				If Ceil(\ScrollBar\State / \ItemHeight) > \State
					ScrollBar_SetState_Meta(\ScrollBar, \State * \ItemHeight)
					Result = #True
				ElseIf Floor((\ScrollBar\State + \Height - \ItemHeight) / \ItemHeight) < \State
					ScrollBar_SetState_Meta(\ScrollBar, \State * \ItemHeight - \Height + \ItemHeight)
					Result = #True
				EndIf
			EndIf
		EndWith
		
		ProcedureReturn Result
	EndProcedure
	
	Procedure VerticalList_FocusTimer(*GadgetData.VerticalListData, Timer)
		RemoveGadgetTimer(Timer)
		
		If VerticalList_StateFocus(*GadgetData.VerticalListData)
			RedrawObject()
		EndIf
	EndProcedure
	
	Procedure VerticalList_ReorderTimer(*GadgetData.VerticalListData, Timer)
		Protected Event.Event
		
		With *GadgetData
			If \ReorderDirection = -1
				If \ScrollBar\State > 0
					Event\EventType = #MouseMove
					Event\MouseX = WindowX(\ReorderWindow) - \DragOriginX
					Event\MouseY = WindowY(\ReorderWindow) - \DragOriginY
					ScrollBar_SetState_Meta(\ScrollBar, Max(0, Floor(\ScrollBar\State / \ItemHeight) - 1) * \ItemHeight)
					VerticalList_EventHandler(*GadgetData, @Event)
				EndIf
			Else
				If \ScrollBar\State < \ScrollBar\Max - \ScrollBar\PageLength
					Event\EventType = #MouseMove
					Event\MouseX = WindowX(\ReorderWindow) - \DragOriginX
					Event\MouseY = WindowY(\ReorderWindow) - \DragOriginY
					ScrollBar_SetState_Meta(\ScrollBar, \ScrollBar\State + \ItemHeight)
					VerticalList_EventHandler(*GadgetData, @Event)
				EndIf
			EndIf
		EndWith
	EndProcedure
	
	Procedure VerticalList_BeginEdit(*GadgetData.VerticalListData)
		Protected Event.Event
		
		With *GadgetData
			If Not \Editable Or \Editing Or \State < 0 Or Not SelectElement(\Items(), \State)
				ProcedureReturn #False
			EndIf
			
			\Editing = #True : SetProp_(GadgetID(\Gadget), "UITK_KeepKeys", 1)
			\String\String = \Items()\Text\OriginalText
			String_ProcessString(\String)
			TextBlock_Ensure(@\Items()\Text)
			
			\String\OriginX = \Items()\Text\TextX + #VerticalList_Margin + \Border
			; TextX (the item icon's share of the row) is already in the origin, so it
			; has to come off the width too, or the box overruns the row to the right.
			\String\Width = \Items()\Text\Width - \Items()\Text\TextX
			\String\OriginY = \State * \ItemHeight - \ScrollBar\State + \Items()\Text\TextY + \Border - 2
			
			Event\EventType = #Focus
			\String\EventHandler(\String, Event)
			StringSetSelection_Meta(\String, 0, Len(\String\String))
		EndWith
		
		ProcedureReturn #True
	EndProcedure
	
	Procedure VerticalList_EndEdit(*GadgetData.VerticalListData, Keep)
		Protected Event.Event, Changed
		
		With *GadgetData
			If Not \Editing
				ProcedureReturn #False
			EndIf
			
			\Editing = #False : RemoveProp_(GadgetID(\Gadget), "UITK_KeepKeys")
			
			If \EditCursor
				\EditCursor = #PB_Cursor_Default
				\OriginalVT\SetGadgetAttribute(\this, #PB_Canvas_Cursor, #PB_Cursor_Default)
			EndIf
			
			If Keep And SelectElement(\Items(), \State)
				Changed = Bool(\Items()\Text\OriginalText <> \String\String)
				\Items()\Text\OriginalText = \String\String
				PrepareVectorTextBlock(@\Items()\Text)
				If Changed
					PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_ItemTextChange)
				EndIf
			EndIf
			
			Event\EventType = #LostFocus
			\String\EventHandler(\String, Event)
		EndWith
		
		ProcedureReturn #True
	EndProcedure
	
	Procedure VerticalList_EventHandler(*GadgetData.VerticalListData, *Event.Event)
		Protected Redraw, Item, *Element, Image, Cursor = *GadgetData\EditCursor, CursorWas = Cursor
		With *GadgetData
			
			Select *Event\EventType
				Case #MouseMove ;{
					If \String And \String\Selecting = #True ;{
						*Event\MouseX - \String\OriginX
						*Event\MouseY - \String\OriginY
						Redraw = \String\EventHandler(\String, *Event)
						;}
					ElseIf \DragState = #Drag_Init ;{
						If Abs(\DragOriginX - *Event\MouseX) > #Drag_Distance Or Abs(\DragOriginY - *Event\MouseY) > #Drag_Distance
							If \Drag 
								Image = CreateImage(#PB_Any, \Width, \ItemHeight, 32, \ThemeData\ShadeColor[#Hot])
								SelectElement(\Items(),\State)
								TextBlock_Ensure(@\Items()\Text)
								
								StartVectorDrawing(ImageVectorOutput(Image))
								VectorSourceColor(\ThemeData\TextColor[#Hot])
								\ItemRedraw(@\Items(), \Border + #VerticalList_Margin, 0, \Width, \ItemHeight, #Hot, \ThemeData)
								StopVectorDrawing()
								
								; Offset the preview so the grabbed point of the row stays under the cursor.
								AdvancedDragPrivate(#Drag_VListItem, ImageID(Image), -\DragOriginX, \State * \ItemHeight - \ScrollBar\State - \DragOriginY)
								\DragState = #Drag_None
								FreeImage(Image)
							Else
								\DragState = #Drag_Active
								\DragOriginX = GadgetX(\Gadget, #PB_Gadget_ScreenCoordinate) - \DragOriginX
								\DragOriginY = GadgetY(\Gadget, #PB_Gadget_ScreenCoordinate) - \DragOriginY + \ItemState * \ItemHeight - \ScrollBar\State
								\ReorderPosition = Clamp(Floor((*Event\MouseY + \ScrollBar\State + \ItemHeight * 0.5) / \ItemHeight), 0, ListSize(\Items()) - 1)
								
								If (ListSize(\Items()) - 1) * \ItemHeight > \Height 
									\VisibleScrollBar = #True
									ScrollBar_SetAttribute_Meta(\ScrollBar, #ScrollBar_Maximum, \ScrollBar\Max - \ItemHeight)
								Else
									\VisibleScrollBar = #False
								EndIf
								
								SelectElement(\Items(), \State) : TextBlock_Ensure(@\Items()\Text)
								StartCanvasVectorDrawing(\ReorderCanvas)
								VectorSourceColor(\ThemeData\ShadeColor[#Hot])
								AddPathBox(0, 0, \Width, \ItemHeight)
								
								FillPath()
								
								SelectElement(\Items(), \State)
								VectorSourceColor(\ThemeData\TextColor[#Hot])
								\ItemRedraw(@\Items(), \Border + #VerticalList_Margin, 0, \Width, \ItemHeight, #Hot, \ThemeData)
								
								StopVectorDrawing()
								
								ResizeWindow(\ReorderWindow, *Event\MouseX + \DragOriginX, *Event\MouseY + \DragOriginY, #PB_Ignore, #PB_Ignore)
								HideWindow(\ReorderWindow, #False, #PB_Window_NoActivate)
								SetActiveGadget(\Gadget)
								Redraw = #True
							EndIf
						EndIf
						;}
					ElseIf \DragState = #Drag_Active ;{
						SetWindowPosPoints(WindowID(\ReorderWindow), 0, *Event\MouseX + \DragOriginX, *Event\MouseY + \DragOriginY, 0, 0, #SWP_NOSIZE | #SWP_NOZORDER | #SWP_NOREDRAW)
						
						If \VisibleScrollBar
							If (*Event\MouseY < 0)
								If Not \ReorderTimer
									\ReorderTimer = AddGadgetTimer(*GadgetData, 400, @VerticalList_ReorderTimer())
									\ReorderDirection = - 1
									ScrollBar_SetState_Meta(\ScrollBar, Max(0, Floor(\ScrollBar\State / \ItemHeight)) * \ItemHeight)
									Redraw = #True
								EndIf
								*Event\MouseY = 0
							ElseIf (*Event\MouseY > \Height)
								If Not \ReorderTimer
									\ReorderTimer = AddGadgetTimer(*GadgetData, 400, @VerticalList_ReorderTimer())
									\ReorderDirection = 1
									ScrollBar_SetState_Meta(\ScrollBar, Max(0, Floor(\ScrollBar\State / \ItemHeight)) * \ItemHeight + (\ItemHeight - \ScrollBar\PageLength % \ItemHeight))
									Redraw = #True
								EndIf
								*Event\MouseY = \Height
							Else
								If \ReorderTimer
									RemoveGadgetTimer(\ReorderTimer)
									\ReorderTimer = 0
								EndIf
							EndIf
						EndIf
						
						Item = Clamp(Floor((*Event\MouseY + \ScrollBar\State + \ItemHeight * 0.5) / \ItemHeight), 0, ListSize(\Items()) - 1)
						Item + Bool(Item >= \State)
						
						If \ReorderPosition <> Item
							\ReorderPosition = Item
							Redraw = #True
						EndIf
						;}
					Else;{
						Cursor = #PB_Cursor_Default
						
						If \VisibleScrollBar And (*Event\MouseX >= \ScrollBar\OriginX Or \ScrollBar\Drag = #True)
							Redraw = ScrollBar_EventHandler(\ScrollBar, *Event)
							
						ElseIf \ScrollBar\MouseState
							\ScrollBar\MouseState = #False
							Redraw = #True
						EndIf
						
						If Not \ScrollBar\MouseState
							Item = Floor((*Event\MouseY + \ScrollBar\State) / \ItemHeight)
							
							If Item >= ListSize(\Items())
								Item = -1
							EndIf
							
							If Item <> \ItemState
								\ItemState = Item
								Redraw = #True
							EndIf
							
							If Item = \State And \Editing
								If *Event\MouseY > \String\OriginY And *Event\MouseY < \String\OriginY + \String\Height And *Event\MouseX > \String\OriginX
									Cursor = #PB_Cursor_IBeam
								EndIf
							EndIf
						Else
							\ItemState = -1
						EndIf
					EndIf ;}
						  ;}
				Case #LeftButtonDown ;{
					If \EditCursor
						*Event\MouseX - \String\OriginX
						*Event\MouseY - \String\OriginY
						Redraw = \String\EventHandler(\String, *Event)
					ElseIf \Editing
						Redraw = VerticalList_EndEdit(*GadgetData, #True)
					EndIf
					
					If \ScrollBar\MouseState
						Redraw + ScrollBar_EventHandler(\ScrollBar, *Event)
					ElseIf \ItemState > -1
						If \ItemState <> \State
							\State = \ItemState
							PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
							AddGadgetTimer(*GadgetData, 200, @VerticalList_FocusTimer())
							Redraw = #True
						EndIf
						
						If \Reorder Or \Drag
							\DragState = #Drag_Init
							\DragOriginX = *Event\MouseX
							\DragOriginY = *Event\MouseY
						EndIf
					EndIf
					;}
				Case #LeftButtonUp ;{
					If \ScrollBar\Drag 
						Redraw = ScrollBar_EventHandler(\ScrollBar, *Event)
					ElseIf \DragState = #Drag_Active
						If \ReorderPosition = ListSize(\Items())
							Item = SelectElement(\Items(), \State)
							MoveElement(\Items(), #PB_List_Last)
						Else
							*Element = SelectElement(\Items(), \ReorderPosition)
							Item = SelectElement(\Items(), \State)
							MoveElement(\Items(), #PB_List_Before, *Element)
						EndIf
						ChangeCurrentElement(\Items(), Item)
						\State = ListIndex(\Items())
						HideWindow(\ReorderWindow, #True)
						
						If \ReorderTimer
							RemoveGadgetTimer(\ReorderTimer)
							\ReorderTimer = 0
						EndIf
						
						VerticalList_UpdateScrollBar(*GadgetData)
						VerticalList_StateFocus(*GadgetData)
						
						PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
						
						Redraw = #True
						\ReorderPosition = -1
					ElseIf \String And \String\Selecting
						*Event\MouseX - \String\OriginX
						*Event\MouseY - \String\OriginY
						Redraw = \String\EventHandler(\String, *Event)
					EndIf
					
					\DragState = #Drag_None
					;}
				Case #MouseLeave ;{
					If \ScrollBar\MouseState
						Redraw = ScrollBar_EventHandler(\ScrollBar, *Event)
					EndIf
					
					If \ItemState > -1
						\ItemState = -1
						Redraw = #True
					EndIf
					;}
				Case #MouseWheel ;{
					Redraw = VerticalList_EndEdit(*GadgetData, #True)
					
					If \VisibleScrollBar
						ScrollBar_SetState_Meta(\ScrollBar, \ScrollBar\State - *Event\Param * \ItemHeight * 0.5)
						*Event\EventType = #MouseMove
						Redraw = Bool(Not VerticalList_EventHandler(*GadgetData, *Event)) | Redraw
					EndIf
					;}
				Case #KeyDown ;{
					If \DragState = #Drag_None
						Select *Event\Param
							Case #PB_Shortcut_Down ;{
								Redraw = VerticalList_EndEdit(*GadgetData, #True)
								If \State < ListSize(\Items()) - 1
									\State + 1
									VerticalList_StateFocus(*GadgetData)
									Redraw = #True
									If Not \Popup
										PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
									EndIf
								EndIf ;}
							Case #PB_Shortcut_Up ;{
								Redraw = VerticalList_EndEdit(*GadgetData, #True)
								If \State > 0
									\State - 1
									VerticalList_StateFocus(*GadgetData)
									Redraw = #True
									If Not \Popup
										PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
									EndIf
								EndIf ;}
							Case #PB_Shortcut_F2 ;{
								Redraw = VerticalList_BeginEdit(*GadgetData)
								;}
							Case #PB_Shortcut_Return ;{
								If \Editing
									Redraw = VerticalList_EndEdit(*GadgetData, #True)
								ElseIf \Popup And \State > -1
									PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
								EndIf
								;}
							Case #PB_Shortcut_Escape ;{
								Redraw = VerticalList_EndEdit(*GadgetData, #False)	; keep the old name
																					;}
							Default													;{
								If \Editing
									Redraw = \String\EventHandler(\String, *Event)
								EndIf
								;}	
						EndSelect
					EndIf
					;}
				Case #LeftDoubleClick ;{
					If \ItemState > -1
						PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_ForcefulChange)
					EndIf
					;}
				Case #LostFocus ;{
					Redraw = VerticalList_EndEdit(*GadgetData, #True)
					;}
				Default ;{
					If \Editing
						*Event\MouseX - \String\OriginX
						*Event\MouseY - \String\OriginY
						Redraw = \String\EventHandler(\String, *Event)
					EndIf
					;}
			EndSelect
			
			If Cursor <> \EditCursor And Cursor <> CursorWas
				\EditCursor = Cursor
				\OriginalVT\SetGadgetAttribute(\this, #PB_Canvas_Cursor, Cursor)
			EndIf
			
			If Redraw
				RedrawObject()
			EndIf
			
		EndWith
		ProcedureReturn Redraw
	EndProcedure
	
	Procedure VerticalList_AddItem(*this.PB_Gadget, Position.l, *Text, ImageID)
		Protected *GadgetData.VerticalListData = *this\vt, *NewItem
		
		With *GadgetData
			VerticalList_EndEdit(*GadgetData, #True)
			
			If Position > -1 And Position < ListSize(\Items())
				SelectElement(\Items(), Position)
				*NewItem = InsertElement(\Items())
			Else
				LastElement(\Items())
				*NewItem = AddElement(\Items())
			EndIf
			
			\Items()\Text\OriginalText = PeekGadgetText(*Text)
			\Items()\Text\Image = ImageID
			\Items()\Text\LineLimit = 1
			\Items()\Text\FontID = \TextBlock\FontID
			\Items()\Text\FontScale = \TextBlock\FontScale
			
			\Items()\Text\Width = \Width - #VerticalList_Margin * 2
			\Items()\Text\Height = \ItemHeight
			\Items()\Text\VAlign = \TextBlock\VAlign
			\Items()\Text\HAlign = \TextBlock\HAlign
			
			\Items()\Text\Dirty = #True
			
			VerticalList_UpdateScrollBar(*GadgetData)
			
			If \SortItem
				SortStructuredList(\Items(), #PB_Sort_Ascending, OffsetOf(VerticalListItem\Text), #PB_String)
			EndIf
			
			ChangeCurrentElement(\Items(), *NewItem)
			Position = ListIndex(\Items())
			
			\State = IndexAfterInsert(\State, Position)
			\ItemState = -1
			
			RedrawObject()
		EndWith
		
		ProcedureReturn Position
	EndProcedure
	
	Procedure VerticalList_RemoveItem(*this.PB_Gadget, Position.l)
		Protected *GadgetData.VerticalListData = *this\vt, *Result
		
		With *GadgetData
			If Position > -1 And Position < ListSize(\Items())
				VerticalList_EndEdit(*GadgetData, Bool(\State <> Position))
				SelectElement(\Items(), Position)
				DeleteElement(\Items())
				
				VerticalList_UpdateScrollBar(*GadgetData)
				
				\State = IndexAfterRemove(\State, Position)
				\ItemState = -1
				
				RedrawObject()
				
				ProcedureReturn #True
			EndIf
		EndWith
	EndProcedure
	
	Procedure VerticalList_SetState(*this.PB_Gadget, State)
		Protected *GadgetData.VerticalListData = *this\vt
		
		With *GadgetData
			VerticalList_EndEdit(*GadgetData, #True)
			
			If State < 0 Or State >= ListSize(\Items())
				State = -1
			EndIf
			
			\State = State
			If State > -1
				VerticalList_StateFocus(*GadgetData)
			EndIf
			
			RedrawObject()
		EndWith
	EndProcedure
	
	Procedure VerticalList_Resize(*this.PB_Gadget, x.l, y.l, Width.l, Height.l)
		Protected *GadgetData.VerticalListData = *this\vt, PreviousWidth
		
		VerticalList_EndEdit(*GadgetData, #True)
		
		*this\VT = *GadgetData\OriginalVT
		ResizeGadget(*GadgetData\Gadget, x, y, Width, Height)
		*this\VT = *GadgetData
		
		With *GadgetData
			PreviousWidth = \Width
			\Width = GadgetWidth(\Gadget)
			\Height = GadgetHeight(\Gadget)
			
			If PreviousWidth <> \Width	; a height-only tick moves no text; a width change is measured by the painter, for the rows it shows
				ForEach \Items()
					\Items()\Text\Width = \Width - #VerticalList_Margin * 2
					\Items()\Text\Dirty = #True
				Next
			EndIf
			
			\MaxDisplayedItem = Ceil((\Height - 2 * \Border) / \ItemHeight)
			
			
			ScrollBar_ResizeMeta(\ScrollBar, \Width - #VerticalList_ToolbarThickness - \Border - 1, \Border + 1, #VerticalList_ToolbarThickness, \Height - \Border * 2 - 2)
			ScrollBar_SetAttribute_Meta(\ScrollBar, #ScrollBar_PageLength, \Height)
			VerticalList_UpdateScrollBar(*GadgetData)
			
			If \Reorder
				SetWindowPosPoints(WindowID(\ReorderWindow), 0, 0, 0, \Width, \ItemHeight, #SWP_NOMOVE | #SWP_NOZORDER | #SWP_NOREDRAW)
				ResizeGadget(\ReorderCanvas, 0, 0, \Width, \ItemHeight)
			EndIf
			
		EndWith
		
		RedrawObject()
	EndProcedure
	
	Procedure VerticalList_FreeGadget(*this.PB_Gadget)
		Protected *GadgetData.VerticalListData = *this\vt
		If *GadgetData\Reorder And IsWindow(*GadgetData\ReorderWindow)
			CloseWindowLater(*GadgetData\ReorderWindow)
		EndIf
		FreeStructureX(*GadgetData\ScrollBar)
		InlineEditor_Free(*GadgetData\String)
		
		ProcedureReturn Default_FreeGadget(*this)
	EndProcedure
	
	; Getters
	Procedure VerticalList_CountItem(*this.PB_Gadget)
		Protected *GadgetData.VerticalListData = *this\vt
		ProcedureReturn ListSize(*GadgetData\Items())
	EndProcedure
	
	Procedure VerticalList_GetItemData(*this.PB_Gadget, Position.l)
		Protected *GadgetData.VerticalListData = *this\vt, *Result
		
		If Position > -1 And Position < ListSize(*GadgetData\Items())
			SelectElement(*GadgetData\Items(), Position)
			*Result = *GadgetData\Items()\Data
		EndIf
		
		ProcedureReturn *Result
	EndProcedure
	
	Procedure.s VerticalList_GetItemText(*this.PB_Gadget, Position.l)
		Protected *GadgetData.VerticalListData = *this\vt, Result.s
		
		If Position > -1 And Position < ListSize(*GadgetData\Items())
			SelectElement(*GadgetData\Items(), Position)
			Result = *GadgetData\Items()\Text\OriginalText
		EndIf
		
		ProcedureReturn Result
	EndProcedure
	
	Procedure VerticalList_GetItemImage(*this.PB_Gadget, Position)
		Protected *GadgetData.VerticalListData = *this\vt
		With *GadgetData
			If Position > -1 And Position < ListSize(\Items())
				SelectElement(\Items(), Position)
				
				ProcedureReturn \Items()\Text\Image
			EndIf
		EndWith
	EndProcedure
	
	
	; Setters
	Procedure VerticalList_SetAttribute(*this.PB_Gadget, Attribute.l, Value)
		Protected *GadgetData.VerticalListData = *this\vt
		
		VerticalList_EndEdit(*GadgetData, #True)
		
		With *GadgetData
			Select Attribute
				Case #Attribute_ItemHeight ;{
					\ItemHeight = Value
					\MaxDisplayedItem = Ceil((\Height - 2 * \Border) / \ItemHeight)
					VerticalList_UpdateScrollBar(*GadgetData)
					
					ForEach \Items()
						\Items()\Text\Height = \ItemHeight
						\Items()\Text\Dirty = #True
					Next
					
					If \Reorder
						SetWindowPosPoints(WindowID(\ReorderWindow), 0, 0, 0, \Width, \ItemHeight, #SWP_NOMOVE | #SWP_NOZORDER | #SWP_NOREDRAW)
						ResizeGadget(\ReorderCanvas, 0, 0, \Width, \ItemHeight)
					EndIf
					
					;}
				Case #Attribute_SortItems ;{
					\SortItem = Value
					;}
				Case #Attribute_TextScale ;{
					\TextBlock\FontScale = Value
					ForEach \Items()
						\Items()\Text\FontScale = Value
						\Items()\Text\Dirty = #True
					Next
					;}
				Default ;{
					Default_SetAttribute(IsGadget(\Gadget), Attribute, Value)
					ProcedureReturn	; already redraws
									;}
			EndSelect
		EndWith
		RedrawObject()
	EndProcedure
	
	Procedure VerticalList_GetAttribute(*this.PB_Gadget, Attribute.l)
		Protected *GadgetData.VerticalListData = *this\vt
		
		With *GadgetData
			Select Attribute
				Case #Attribute_ItemHeight
					ProcedureReturn \ItemHeight
				Case #Attribute_VerticalList_HoverRow
					ProcedureReturn \ItemState
			EndSelect
		EndWith
		
		ProcedureReturn Default_GetAttribute(*this, Attribute)
	EndProcedure
	
	Procedure VerticalList_SetItemData(*this.PB_Gadget, Position.l, *Data)
		Protected *GadgetData.VerticalListData = *this\vt
		
		If Position > -1 And Position < ListSize(*GadgetData\Items())
			SelectElement(*GadgetData\Items(), Position)
			*GadgetData\Items()\Data = *Data
			
			RedrawObject()
		EndIf
	EndProcedure
	
	Procedure VerticalList_SetItemText(*this.PB_Gadget, Position.l, *Text)
		Protected *GadgetData.VerticalListData = *this\vt, *Result
		
		VerticalList_EndEdit(*GadgetData, #True)
		
		With *GadgetData
			If Position > -1 And Position < ListSize(\Items())
				SelectElement(\Items(), Position)
				\Items()\Text\OriginalText = PeekGadgetText(*Text)
				\Items()\Text\Dirty = #True
				RedrawObject()
				ProcedureReturn #True
			EndIf
		EndWith
	EndProcedure
	
	Procedure VerticalList_SetFont(*this.PB_Gadget, FontID)
		Protected *GadgetData.VerticalListData = *this\vt
		
		VerticalList_EndEdit(*GadgetData, #True)
		
		With *GadgetData
			\TextBlock\FontID = FontID
			
			ForEach \Items()
				\Items()\Text\FontID = FontID
				\Items()\Text\Dirty = #True
			Next
			
			RedrawObject()
		EndWith
	EndProcedure
	
	Procedure VerticalList_Meta(*GadgetData.VerticalListData, *ThemeData.Theme, Gadget, x, y, Width, Height, Flags, *CustomItem)
		*GadgetData\ThemeData = *ThemeData
		InitializeObject(VerticalList)
		
		With *GadgetData
			\TextBlock\Width = Width - #VerticalList_Margin
			
			If Not (Flags & (#VAlignCenter | #VAlignBottom))
				\TextBlock\VAlign = #VAlignCenter
			EndIf
			
			If *CustomItem
				\ItemRedraw = *CustomItem 
			Else
				\ItemRedraw = @VerticalList_ItemRedraw() 
			EndIf
			
			\ItemHeight = #VerticalList_ItemHeight
			\State = -1
			\ItemState = -1
			\MaxDisplayedItem = Ceil((\Height - 2 * \Border) / \ItemHeight)
			AllocateStructureX(*GadgetData\ScrollBar, ScrollBarData)
			\ReorderPosition = -1
			
			If Flags & #ReOrder
				\Reorder = #True
				ReorderGhost_Create(@\ReorderWindow, @\ReorderCanvas, Width, \ItemHeight, 0, "UITK_VerticalData", *GadgetData, @VerticalList_DragCanvasHandler(), #PB_EventType_MouseWheel)
			Else
				\Drag = Flags & #Drag
			EndIf
			
			ScrollBar_Meta(\ScrollBar, *ThemeData, - 1, Width - #VerticalList_ToolbarThickness - \Border - 1, \Border + 1, #VerticalList_ToolbarThickness, Height - \Border * 2 - 2, 0, \ItemHeight, Height , #Gadget_Vertical)
			
			\VT\SetGadgetAttribute = @VerticalList_SetAttribute()
			\VT\GetGadgetAttribute = @VerticalList_GetAttribute()
			\VT\CountGadgetItems = @VerticalList_CountItem()
			\VT\SetGadgetItemData = @VerticalList_SetItemData()
			\VT\GetGadgetItemData = @VerticalList_GetItemData()
			\VT\RemoveGadgetItem = @VerticalList_RemoveItem()
			\VT\AddGadgetItem2 = @VerticalList_AddItem()
			\VT\SetGadgetState = @VerticalList_SetState()
			\VT\ResizeGadget = @VerticalList_Resize()
			\VT\GetGadgetItemText = @VerticalList_GetItemText()
			\VT\SetGadgetItemText = @VerticalList_SetItemText()
			\VT\FreeGadget = @VerticalList_FreeGadget()
			\VT\GetGadgetItemImage = @VerticalList_GetItemImage()
			\VT\SetGadgetFont = @VerticalList_SetFont()
			
			; Enable only the needed events
			\SupportedEvent[#MouseWheel] = #True
			\SupportedEvent[#MouseLeave] = #True
			\SupportedEvent[#MouseMove] = #True
			\SupportedEvent[#LeftButtonDown] = #True
			\SupportedEvent[#LeftButtonUp] = #True
			\SupportedEvent[#LeftDoubleClick] = #True
			\SupportedEvent[#KeyDown] = #True
			
			\Editable = Bool(Flags & #Editable)
			\EditCursor = #PB_Cursor_Default
			If \Editable
				\String = InlineEditor_Create(*GadgetData, *ThemeData, \Width, 20, #HAlignLeft)
				String_SupportedEvents()
				CloseGadgetList()
			EndIf
			
		EndWith
		
	EndProcedure
	
	Procedure VerticalList(Gadget, x, y, Width, Height, Flags = #Default, *CustomItem = #False)
		Protected Result, *this.PB_Gadget, *GadgetData.VerticalListData, *ThemeData
		
		If AccessibilityMode
			Result = ListViewGadget(Gadget, x, y, Width, Height)
		Else
			Result = CanvasGadget(Gadget, x, y, Width, Height, #PB_Canvas_Keyboard | (Bool(Flags & #Editable) * #PB_Canvas_Container))
			
			If Result
				CreateGadgetObject(VerticalListData)
				VerticalList_Meta(*GadgetData, *ThemeData, Gadget, x, y, Width, Height, Flags, *CustomItem)
				
				RedrawObject()
			EndIf
		EndIf
		
		ProcedureReturn Result
	EndProcedure
	
	Procedure VerticalList_Popup(x, y, Width, Height)	; the dropdowns built on a VerticalList stay custom in AccessibilityMode: a ListView has no Change on pick
		Protected Accessibility = AccessibilityMode, Gadget, *this.PB_Gadget, *GadgetData.VerticalListData
		
		AccessibilityMode = #False
		Gadget = VerticalList(#PB_Any, x, y, Width, Height)
		AccessibilityMode = Accessibility
		
		*this = IsGadget(Gadget)
		*GadgetData = *this\vt
		*GadgetData\Popup = #True
		
		ProcedureReturn Gadget
	EndProcedure
	;}
	
	;{ HorizontalList
	#HList_ItemHeight = 100
	
	Structure HorizontalList_Item
		ImageX.l
		ImageY.l
		imageID.i
		Text.Text
	EndStructure
	
	Structure HorizontalListData Extends GadgetData
		ItemWidth.l
		HoverItem.l			; hovered item index, -1 when none (the base \MouseState stays a #Cold/#Warm/#Hot state)
		VisibleScrollBar.b
		InternalWidth.l
		DragOriginX.l
		DragOriginY.l
		
		Editable.l
		Editing.b
		EditCursor.b
		
		Drag.b
		DragState.b
		List Items.HorizontalList_Item()
		*ScrollBar.ScrollBarData
		*String.StringData
	EndStructure
	
	Declare HorizontalList_EndEdit(*GadgetData.HorizontalListData, Keep)
	
	Procedure HorizontalList_ItemRedraw(*Item.HorizontalList_Item, X, Y, Width, Height, State, *Theme.Theme)
		If State = #Hot
			AddPathBox(X, Y, Width, Height)
			VectorSourceColor(*Theme\ShadeColor[#Hot])
			FillPath()
			VectorSourceColor(*Theme\TextColor[#Cold])
		ElseIf State = #Warm
			AddPathBox(X, Y, Width, Height)
			VectorSourceColor(*Theme\ShadeColor[#Warm])
			FillPath()
			VectorSourceColor(*Theme\TextColor[#Cold])
		EndIf
		
		If *Item\imageID
			MovePathCursor(X + *Item\ImageX, Y + *Item\ImageY)
			DrawImageInPoints(*Item\imageID)
		EndIf
		
		DrawVectorTextBlock(@*Item\Text, X, Y)
	EndProcedure
	
	Procedure HorizontalList_Redraw(*GadgetData.HorizontalListData)
		With *GadgetData
			Protected X = \OriginX + \Border
			
			If \Border
				AddPathRoundedBox(\OriginX + 1, \OriginY + 1, \Width - 2, \Height - 2, \ThemeData\CornerRadius, \CornerType)
				VectorSourceColor(*GadgetData\ThemeData\LineColor[#Cold])
				StrokePath(2, #PB_Path_Preserve)
			Else
				AddPathRoundedBox(\OriginX, \OriginY, \Width, \Height, \ThemeData\CornerRadius, \CornerType)
			EndIf
			
			VectorSourceColor(\ThemeData\ShadeColor[#Cold])
			ClipPath(#PB_Path_Preserve)
			FillPath()
			
			If ListSize(\Items())
				VectorFont(\TextBlock\FontID)
				VectorSourceColor(\ThemeData\TextColor[#Cold])
				
				If \VisibleScrollBar And \ScrollBar\State And SelectElement(\Items(), Floor(\ScrollBar\State / \ItemWidth))
					X - (\ScrollBar\State % \ItemWidth)
				Else
					FirstElement(\Items())
				EndIf
				
				Repeat
					If ListIndex(\Items()) = \State
						HorizontalList_ItemRedraw(@\Items(), X, \OriginY, \ItemWidth, \Height, #Hot, \ThemeData)
						
						SaveVectorState()
						If \Editing
							String_Redraw(\String)
						EndIf
						RestoreVectorState()
					ElseIf ListIndex(\Items()) = \HoverItem
						HorizontalList_ItemRedraw(@\Items(), X, \OriginY, \ItemWidth, \Height, #Warm, \ThemeData)
					Else
						HorizontalList_ItemRedraw(@\Items(), X, \OriginY, \ItemWidth, \Height, #Cold, \ThemeData)
					EndIf
					
					X + \ItemWidth
				Until X > \Width Or Not NextElement(\Items())
			EndIf
			
			If \VisibleScrollBar
				\ScrollBar\Redraw(\ScrollBar)
			EndIf
		EndWith
	EndProcedure
	
	Procedure HorizontalList_LayoutItem(*GadgetData.HorizontalListData, *Item.HorizontalList_Item)
		Protected HBitmap.UITK_BitmapInfo
		
		With *GadgetData
			*Item\Text\Width = \ItemWidth
			*Item\Text\Height = Floor(\Height * 0.9)
			PrepareVectorTextBlock(@*Item\Text)
			
			If *Item\imageID
				UITK_GetImageSize(*Item\imageID, @HBitmap)
				*Item\ImageX = (\ItemWidth - HBitmap\bmWidth) * 0.5
				*Item\ImageY = (\Height - 20 - HBitmap\bmHeight) * 0.5
			EndIf
		EndWith
	EndProcedure
	
	Procedure HorizontalList_UpdateScrollBar(*GadgetData.HorizontalListData)
		With *GadgetData
			\InternalWidth = ListSize(\Items()) * \ItemWidth
			If \InternalWidth > \Width
				\VisibleScrollBar = #True
				ScrollBar_SetAttribute_Meta(\ScrollBar, #ScrollBar_Maximum, \InternalWidth)
			Else
				\VisibleScrollBar = #False
				ScrollBar_SetState_Meta(\ScrollBar, 0)
			EndIf
		EndWith
	EndProcedure
	
	Procedure HorizontalList_Resize(*This.PB_Gadget, x.l, y.l, Width.l, Height.l)
		Protected *GadgetData.HorizontalListData = *this\vt, PreviousHeight
		
		HorizontalList_EndEdit(*GadgetData, #True)
		
		*this\VT = *GadgetData\OriginalVT
		ResizeGadget(*GadgetData\Gadget, x, y, Width, Height)
		*this\VT = *GadgetData
		
		With *GadgetData
			PreviousHeight = \Height
			\Width = GadgetWidth(\Gadget)
			\Height = GadgetHeight(\Gadget)
			
			ScrollBar_ResizeMeta(\ScrollBar, \Border + 1, \Height - \Border - 1 - #VerticalList_ToolbarThickness, \Width - \Border * 2 - 2, #VerticalList_ToolbarThickness)
			ScrollBar_SetAttribute_Meta(\ScrollBar, #ScrollBar_PageLength, \Width)
			
			HorizontalList_UpdateScrollBar(*GadgetData)
			
			If PreviousHeight <> \Height
				BeginMeasuring()
				ForEach \Items()
					HorizontalList_LayoutItem(*GadgetData, @\Items())
				Next
				EndMeasuring()
			EndIf
			
			RedrawObject()
		EndWith
	EndProcedure
	
	Procedure HorizontalList_StateFocus(*GadgetData.HorizontalListData)
		Protected Result
		
		With *GadgetData
			If \VisibleScrollBar
				If Ceil(\ScrollBar\State / \ItemWidth) > \State
					ScrollBar_SetState_Meta(\ScrollBar, \State * \ItemWidth)
					Result = #True
				ElseIf Floor((\ScrollBar\State + \Width - \ItemWidth) / \ItemWidth) < \State
					ScrollBar_SetState_Meta(\ScrollBar, \State * \ItemWidth - \Width + \ItemWidth)
					Result = #True
				EndIf
			EndIf
		EndWith
		
		ProcedureReturn Result
	EndProcedure
	
	Procedure HorizontalList_FocusTimer(*GadgetData.HorizontalListData, Timer)
		RemoveGadgetTimer(Timer)
		
		If HorizontalList_StateFocus(*GadgetData)
			RedrawObject()
		EndIf
	EndProcedure
	
	Procedure HorizontalList_BeginEdit(*GadgetData.HorizontalListData)
		Protected Event.Event
		
		With *GadgetData
			If Not \Editable Or \Editing Or \State < 0 Or Not SelectElement(\Items(), \State)
				ProcedureReturn #False
			EndIf
			
			\Editing = #True : SetProp_(GadgetID(\Gadget), "UITK_KeepKeys", 1)
			\String\String = \Items()\Text\OriginalText
			String_ProcessString(\String)
			
			\String\OriginX = \State * \ItemWidth - \ScrollBar\State + \Border
			\String\Width = \ItemWidth
			\String\OriginY = \Items()\Text\TextY - 1
			
			Event\EventType = #Focus
			\String\EventHandler(\String, Event)
			StringSetSelection_Meta(\String, 0, Len(\String\String))
		EndWith
		
		ProcedureReturn #True
	EndProcedure
	
	Procedure HorizontalList_EndEdit(*GadgetData.HorizontalListData, Keep)
		Protected Event.Event, Changed
		
		With *GadgetData
			If Not \Editing
				ProcedureReturn #False
			EndIf
			
			\Editing = #False : RemoveProp_(GadgetID(\Gadget), "UITK_KeepKeys")
			
			If \EditCursor	; left standing it sends the next click into a String that is no longer open
				\EditCursor = #PB_Cursor_Default
				\OriginalVT\SetGadgetAttribute(\this, #PB_Canvas_Cursor, #PB_Cursor_Default)
			EndIf
			
			If Keep And SelectElement(\Items(), \State)
				Changed = Bool(\Items()\Text\OriginalText <> \String\String)
				\Items()\Text\OriginalText = \String\String
				PrepareVectorTextBlock(@\Items()\Text)
				If Changed
					PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_ItemTextChange)
				EndIf
			EndIf
			
			Event\EventType = #LostFocus
			\String\EventHandler(\String, Event)
		EndWith
		
		ProcedureReturn #True
	EndProcedure
	
	Procedure HorizontalList_EventHandler(*GadgetData.HorizontalListData, *Event.Event)
		Protected Redraw, HoverItem, Keyboard, Image, Cursor = *GadgetData\EditCursor, CursorWas = Cursor
		
		With *GadgetData
			Select *Event\EventType
				Case #Input ;{
					If \Editing
						Redraw = \String\EventHandler(\String, *Event)
					EndIf
					;}
				Case #MouseMove ;{
					If \EditCursor = #PB_Cursor_IBeam And \String\Selecting = #True
						*Event\MouseX - \String\OriginX
						*Event\MouseY - \String\OriginY
						Redraw = \String\EventHandler(\String, *Event)
					Else
						Cursor = #PB_Cursor_Default
						If \DragState = #Drag_None ;{
							If \VisibleScrollBar And (*Event\MouseY >= \ScrollBar\OriginY Or \ScrollBar\Drag = #True)
								Redraw = ScrollBar_EventHandler(\ScrollBar, *Event)
							ElseIf \ScrollBar\MouseState
								\ScrollBar\MouseState = #False
								Redraw = #True
							EndIf
							
							If Not \ScrollBar\MouseState
								HoverItem = Floor((*Event\MouseX + \ScrollBar\State) / \ItemWidth)
								If HoverItem >= ListSize(\Items())
									HoverItem = -1
								EndIf
								If HoverItem <> \HoverItem
									\HoverItem = HoverItem
									Redraw = #True
								EndIf
								
								If HoverItem = \State
									If \Editing
										If *Event\MouseY > \String\OriginY And *Event\MouseY < \String\OriginY + \String\Height
											Cursor = #PB_Cursor_IBeam
										EndIf
									EndIf
								EndIf
							ElseIf \HoverItem > -1
								\HoverItem = -1
								Redraw = #True
							EndIf
							;}
						ElseIf \DragState = #Drag_Init ;{
							If Abs(\DragOriginX - *Event\MouseX) > 7 Or Abs(\DragOriginY - *Event\MouseY) > 7
								Image = CreateImage(#PB_Any, \ItemWidth, \Height, 32, \ThemeData\ShadeColor[#Cold])
								StartVectorDrawing(ImageVectorOutput(Image))
								VectorFont(\TextBlock\FontID)
								VectorSourceColor(\ThemeData\TextColor[#Cold])
								SelectElement(\Items(),\State)
								HorizontalList_ItemRedraw(@\Items(), 0, 0, \ItemWidth, \Height, #Hot, \ThemeData)
								StopVectorDrawing()
								; Offset the preview so the grabbed point of the item stays under the cursor.
								AdvancedDragPrivate(#Drag_HListItem, ImageID(Image), \Border + \State * \ItemWidth - \ScrollBar\State - \DragOriginX, -\DragOriginY)
								\DragState = #Drag_None
								FreeImage(Image)
							EndIf
							;}
						EndIf
					EndIf
					;}
				Case #MouseLeave ;{
					If \ScrollBar\MouseState
						Redraw = ScrollBar_EventHandler(\ScrollBar, *Event)
					ElseIf \HoverItem > -1
						\HoverItem = -1
						Redraw = #True
					EndIf
					
					;}
				Case #LeftButtonDown ;{
					If \EditCursor
						*Event\MouseX - \String\OriginX
						*Event\MouseY - \String\OriginY
						Redraw = \String\EventHandler(\String, *Event)
					ElseIf \Editing
						Redraw = HorizontalList_EndEdit(*GadgetData, #True)
					EndIf
					
					If \ScrollBar\MouseState
						Redraw + ScrollBar_EventHandler(\ScrollBar, *Event)
					ElseIf \HoverItem > -1
						If \State <> \HoverItem
							\State = \HoverItem
							Redraw = #True
							PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
							AddGadgetTimer(*GadgetData, 200, @HorizontalList_FocusTimer())
							
							If \Drag
								\DragState = #Drag_Init
								\DragOriginX = *Event\MouseX
								\DragOriginY = *Event\MouseY
							EndIf
						Else
							If \Drag
								\DragState = #Drag_Init
								\DragOriginX = *Event\MouseX
								\DragOriginY = *Event\MouseY
							EndIf
						EndIf
					EndIf
					;}
				Case #LeftButtonUp ;{
					If \EditCursor = #PB_Cursor_IBeam And \String\Selecting = #True
						Redraw = \String\EventHandler(\String, *Event)
					Else
						If \ScrollBar\Drag 
							Redraw = ScrollBar_EventHandler(\ScrollBar, *Event)
						EndIf
						\DragState = #Drag_None
					EndIf
					;}
				Case #LeftDoubleClick ;{
					If \HoverItem > -1
						PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_ForcefulChange)
					EndIf
					;}
				Case #KeyDown ;{
					Select *Event\Param
						Case #PB_Shortcut_Left ;{
							If \Editing
								Redraw = \String\EventHandler(\String, *Event)
							ElseIf \State > 0
								\State - 1
								HorizontalList_StateFocus(*GadgetData)
								Redraw = #True
								PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
							EndIf ;}
						Case #PB_Shortcut_Right ;{
							If \Editing
								Redraw = \String\EventHandler(\String, *Event)
							ElseIf \State < ListSize(\Items()) - 1
								\State + 1
								HorizontalList_StateFocus(*GadgetData)
								Redraw = #True
								PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
							EndIf ;}
						Case #PB_Shortcut_F2 ;{
							Redraw = HorizontalList_BeginEdit(*GadgetData)
							;}
						Case #PB_Shortcut_Escape ;{
							Redraw = HorizontalList_EndEdit(*GadgetData, #False)	; keep the old name
																					;}
						Case #PB_Shortcut_Return									;{
							Redraw = HorizontalList_EndEdit(*GadgetData, #True)
							;}
						Default	  ;{
							If \Editing
								Redraw = \String\EventHandler(\String, *Event)
							EndIf
							;}
					EndSelect
					;}
				Case #LostFocus ;{
					Redraw = HorizontalList_EndEdit(*GadgetData, #True)
					;}
				Case #MouseWheel ;{
					Redraw = HorizontalList_EndEdit(*GadgetData, #True)
					
					If \VisibleScrollBar
						ScrollBar_SetState_Meta(\ScrollBar, \ScrollBar\State - *Event\Param * \ItemWidth * 0.5)
						*Event\EventType = #MouseMove
						Redraw = Bool(Not HorizontalList_EventHandler(*GadgetData, *Event)) | Redraw
					EndIf
					;}
				Default ;{
					If \Editing
						*Event\MouseX - \String\OriginX
						*Event\MouseY - \String\OriginY
						Redraw = \String\EventHandler(\String, *Event)
					EndIf
					;}
			EndSelect
			
			If Cursor <> \EditCursor And Cursor <> CursorWas
				\EditCursor = Cursor
				\OriginalVT\SetGadgetAttribute(\this, #PB_Canvas_Cursor, Cursor)
			EndIf
			
			If Redraw
				RedrawObject()
			EndIf
		EndWith
	EndProcedure
	
	Procedure HorizontalList_AddItem(*This.PB_Gadget, Position.l, *Text, ImageID, Flags.l)
		Protected *GadgetData.HorizontalListData = *this\vt, *NewItem.HorizontalList_Item
		HorizontalList_EndEdit(*GadgetData, #True)
		
		With *GadgetData
			
			If Position > -1 And Position < ListSize(\Items())
				SelectElement(\Items(), Position)
				*NewItem = InsertElement(\Items())
			Else
				LastElement(\Items())
				*NewItem = AddElement(\Items())
			EndIf
			
			*NewItem\Text\OriginalText = PeekGadgetText(*Text)
			*NewItem\Text\LineLimit = 1
			*NewItem\Text\FontID = \TextBlock\FontID
			*NewItem\Text\VAlign = #VAlignBottom
			*NewItem\Text\HAlign = #HAlignCenter
			*NewItem\imageID = ImageID
			HorizontalList_LayoutItem(*GadgetData, *NewItem)
			
			HorizontalList_UpdateScrollBar(*GadgetData)
			
			ChangeCurrentElement(\Items(), *NewItem)
			Position = ListIndex(\Items())
			\State = IndexAfterInsert(\State, Position)
			\HoverItem = -1
			RedrawObject()
		EndWith
		
		ProcedureReturn Position
	EndProcedure
	
	Procedure HorizontalList_RemoveItem(*This.PB_Gadget, Position.l)
		Protected *GadgetData.HorizontalListData = *this\vt
		
		With *GadgetData
			If Position > -1 And Position < ListSize(\Items())
				HorizontalList_EndEdit(*GadgetData, Bool(\State <> Position))
				SelectElement(\Items(), Position)
				DeleteElement(\Items())
				HorizontalList_UpdateScrollBar(*GadgetData)
				
				\State = IndexAfterRemove(\State, Position)
				\HoverItem = -1
				
				RedrawObject()
			EndIf
		EndWith
	EndProcedure
	
	Procedure HorizontalList_CountItem(*This.PB_Gadget)
		Protected *GadgetData.HorizontalListData = *this\vt
		
		ProcedureReturn ListSize(*GadgetData\Items())
	EndProcedure
	
	Procedure HorizontalList_FreeGadget(*this.PB_Gadget)
		Protected *GadgetData.HorizontalListData = *this\vt
		
		FreeStructureX(*GadgetData\ScrollBar)
		InlineEditor_Free(*GadgetData\String)
		
		ProcedureReturn Default_FreeGadget(*this)
	EndProcedure
	
	
	; Getters
	Procedure HorizontalList_SetItemText(*this.PB_Gadget, Position.l, *Text)
		Protected *GadgetData.HorizontalListData = *this\vt
		
		HorizontalList_EndEdit(*GadgetData, #True)
		
		With *GadgetData
			If Position > -1 And Position < ListSize(\Items())
				SelectElement(\Items(), Position)
				\Items()\Text\OriginalText = PeekGadgetText(*Text)
				PrepareVectorTextBlock(@\Items()\Text)
				RedrawObject()
				ProcedureReturn #True
			EndIf
		EndWith
	EndProcedure
	
	Procedure.s HorizontalList_GetItemText(*this.PB_Gadget, Position.l)
		Protected *GadgetData.HorizontalListData = *this\vt
		With *GadgetData
			If Position > -1 And Position < ListSize(\Items())
				SelectElement(\Items(), Position)
				ProcedureReturn \Items()\Text\OriginalText
			EndIf
		EndWith
	EndProcedure
	
	Procedure HorizontalList_GetItemImage(*this.PB_Gadget, Position)
		Protected *GadgetData.HorizontalListData = *this\vt
		With *GadgetData
			If Position > -1 And Position < ListSize(\Items())
				SelectElement(\Items(), Position)
				
				ProcedureReturn \Items()\imageID
			EndIf
		EndWith
	EndProcedure
	
	
	; Setters
	Procedure HorizontalList_SetState(*this.PB_Gadget, State)
		Protected *GadgetData.HorizontalListData = *this\vt
		
		With *GadgetData
			HorizontalList_EndEdit(*GadgetData, #True)
			
			If State < 0 Or State >= ListSize(\Items())
				State = -1
			EndIf
			
			\State = State
			If State > -1
				HorizontalList_StateFocus(*GadgetData)
			EndIf
			
			RedrawObject()
		EndWith
	EndProcedure
	
	Procedure HorizontalList_SetAttribute(*this.PB_Gadget, Attribute.l, Value)
		Protected *GadgetData.HorizontalListData = *this\vt
		
		HorizontalList_EndEdit(*GadgetData, #True)
		
		With *GadgetData
			Select Attribute
				Case #Attribute_ItemWidth ;{
					\ItemWidth = Value
					HorizontalList_UpdateScrollBar(*GadgetData)
					
					BeginMeasuring()	
					ForEach \Items()
						HorizontalList_LayoutItem(*GadgetData, @\Items())
					Next
					EndMeasuring()
					;}
				Default ;{
					Default_SetAttribute(IsGadget(\Gadget), Attribute, Value)
					ProcedureReturn	; already redraws
									;}
			EndSelect
		EndWith
		RedrawObject()
	EndProcedure
	
	
	Procedure HorizontalList_Meta(*GadgetData.HorizontalListData, *ThemeData.Theme, Gadget, x, y, Width, Height, Flags)
		*GadgetData\ThemeData = *ThemeData
		InitializeObject(HorizontalList)
		
		With *GadgetData
			AllocateStructureX(\ScrollBar, ScrollBarData)
			\VisibleScrollBar = #False
			\ItemWidth = Height
			\State = -1
			\HoverItem = -1
			\Drag = Bool(Flags & #Drag)
			
			ScrollBar_Meta(\ScrollBar, *ThemeData, -1, \Border + 1, \Height - \Border - 1 - #VerticalList_ToolbarThickness, \Width - \Border * 2 - 2, #VerticalList_ToolbarThickness, 0, 0, \Width, #Null)
			
			\VT\AddGadgetItem2 = @HorizontalList_AddItem()
			\VT\RemoveGadgetItem = @HorizontalList_RemoveItem()
			\VT\SetGadgetState = @HorizontalList_SetState()
			\VT\ResizeGadget = @HorizontalList_Resize()
			\VT\SetGadgetAttribute = @HorizontalList_SetAttribute()
			\VT\CountGadgetItems = @HorizontalList_CountItem()
			\VT\GetGadgetItemImage = @HorizontalList_GetItemImage()
			\VT\GetGadgetItemText = @HorizontalList_GetItemText()
			\VT\SetGadgetItemText = @HorizontalList_SetItemText()
			\VT\FreeGadget = @HorizontalList_FreeGadget()
			
			; Enable only the needed events
			\SupportedEvent[#MouseWheel] = #True
			\SupportedEvent[#MouseLeave] = #True
			\SupportedEvent[#MouseMove] = #True
			\SupportedEvent[#LeftButtonDown] = #True
			\SupportedEvent[#LeftButtonUp] = #True
			\SupportedEvent[#LeftDoubleClick] = #True
			\SupportedEvent[#KeyDown] = #True
			
			\Editable = Bool(Flags & #Editable)
			\EditCursor = #PB_Cursor_Default
			If \Editable
				\String = InlineEditor_Create(*GadgetData, *ThemeData, \ItemWidth, 20, #HAlignCenter)
				String_SupportedEvents()
				CloseGadgetList()
			EndIf
			
		EndWith
	EndProcedure
	
	Procedure HorizontalList(Gadget, x, y, Width, Height, Flags = #Default)
		Protected Result, *this.PB_Gadget, *GadgetData.HorizontalListData, *ThemeData
		
		Result = CanvasGadget(Gadget, x, y, Width, Height, #PB_Canvas_Keyboard | (Bool(Flags & #Editable) * #PB_Canvas_Container))	; no native equivalent: custom in AccessibilityMode too
		
		If Result
			CreateGadgetObject(HorizontalListData)
			HorizontalList_Meta(*GadgetData, *ThemeData, Gadget, x, y, Width, Height, Flags)
			
			RedrawObject()
		EndIf
		
		ProcedureReturn Result
	EndProcedure
	;}
	
	;{ TrackBar
	#TrackBar_Thickness = 7
	#TrackBar_CursorWidth = 10
	#TrackBar_CursorHeight = 24
	#TrackBar_IndentWidth = 20
	#TrackBar_Margin = 1
	
	Structure TrackBarIndent
		Text.s
		Position.l
	EndStructure
	
	Structure TrackBarData Extends GadgetData
		Minimum.i
		Maximum.i
		Vertical.b
		Drag.b
		DragOffset.i
		Hover.b
		DisplayState.b
		Unit.s
		Scale.d
		List Items.TrackBarIndent()
	EndStructure
	
	Procedure TrackBar_Redraw(*GadgetData.TrackBarData)
		Protected Progress, X, Y, Ratio.d, TextHeight, Height, Width, Text.s, TextWidth
		
		With *GadgetData
			VectorFont(\TextBlock\FontID, \TextBlock\FontScale)
			VectorSourceColor(\ThemeData\LineColor[#Cold])
			TextHeight = VectorTextHeight("a")
			
			If \Vertical
				Height = \Height - 2 * #TrackBar_Margin
				Ratio = (Height - #TrackBar_CursorWidth) / (\Maximum - \Minimum)
				Progress = Round((\State - \Minimum) * Ratio, #PB_Round_Nearest)
				
				If \TextBlock\HAlign = #HAlignRight
					X = \OriginX + \Width - #TrackBar_CursorHeight - #TrackBar_Margin
					
					ForEach \Items()
						Y = Round((\Items()\Position - \Minimum) * Ratio + #TrackBar_Thickness * 0.5 + #TrackBar_Margin, #PB_Round_Nearest)
						MovePathCursor(X + 2, Y + 1)
						AddPathLine(#TrackBar_IndentWidth, 0, #PB_Path_Relative)
						MovePathCursor(0, Y - Floor(TextHeight * 0.5 ))
						DrawVectorParagraph(\Items()\Text, \Width - X, TextHeight, #PB_VectorParagraph_Right)
					Next
					
					If \DisplayState
						MovePathCursor(0, \OriginY  + #TrackBar_Thickness + Progress - Floor(TextHeight * 0.5 ))
						If \Scale = 1
							DrawVectorParagraph(Str(\State) + \Unit, \Width - X, TextHeight, #PB_VectorParagraph_Right)
						Else
							DrawVectorParagraph(StrD(\State * \Scale, 1) + \Unit, \Width - X, TextHeight, #PB_VectorParagraph_Right)
						EndIf
					EndIf
				Else
					X = \OriginX + #TrackBar_Margin
					
					ForEach \Items()
						Y = Round((\Items()\Position - \Minimum) * Ratio + #TrackBar_Thickness * 0.5 + #TrackBar_Margin, #PB_Round_Nearest)
						MovePathCursor(X + 2, Y + 1)
						AddPathLine(#TrackBar_IndentWidth, 0, #PB_Path_Relative)
						MovePathCursor(X + #TrackBar_CursorHeight + #TrackBar_Margin, Y - Floor(TextHeight * 0.5 ))
						DrawVectorParagraph(\Items()\Text, \Width, TextHeight, #PB_VectorParagraph_Left)
					Next
					
					If \DisplayState
						MovePathCursor(X + #TrackBar_CursorHeight + #TrackBar_Margin, \OriginY  + #TrackBar_Thickness + Progress - Floor(TextHeight * 0.5 ))
						If \Scale = 1
							DrawVectorParagraph(Str(\State) + \Unit, \Width, TextHeight, #PB_VectorParagraph_Left)
						Else
							DrawVectorParagraph(StrD(\State * \Scale, 1) + \Unit, \Width, TextHeight, #PB_VectorParagraph_Left)
						EndIf
					EndIf
				EndIf
				
				X + #TrackBar_CursorHeight * 0.5
				Y = \OriginY + #TrackBar_Margin
				
				VectorSourceColor(\ThemeData\ShadeColor[#Warm])
				StrokePath(2)
				AddPathBox(X - #TrackBar_Thickness * 0.5, Y + #TrackBar_Thickness * 0.5 + Progress, #TrackBar_Thickness, Height - #TrackBar_Thickness - Progress)
				AddPathCircle(X, Y + Height - #TrackBar_Thickness * 0.5, #TrackBar_Thickness * 0.5)
				FillPath(#PB_Path_Winding)
				
				VectorSourceColor(\ThemeData\Special3[#Cold])
				AddPathCircle(X, Y + #TrackBar_Thickness * 0.5, #TrackBar_Thickness * 0.5)
				AddPathBox(X - #TrackBar_Thickness * 0.5, Y + #TrackBar_Thickness * 0.5, #TrackBar_Thickness, Progress)
				FillPath(#PB_Path_Winding)
				
				AddPathRoundedBox(X - #TrackBar_CursorHeight * 0.5, Y + Progress, #TrackBar_CursorHeight, #TrackBar_CursorWidth, 3)
			Else
				Width = \Width - 2 * #TrackBar_Margin
				Ratio = (Width - #TrackBar_CursorWidth) / (\Maximum - \Minimum)
				Progress = Round((\State - \Minimum) * Ratio, #PB_Round_Nearest)
				
				If \TextBlock\VAlign = #VAlignTop
					Y = \OriginY + #TrackBar_Margin
					
					ForEach \Items()
						X = Round((\Items()\Position - \Minimum) * Ratio + #TrackBar_Thickness * 0.5 + #TrackBar_Margin, #PB_Round_Nearest)
						
						MovePathCursor(X + 1, Y + 2)
						AddPathLine(0, #TrackBar_IndentWidth, #PB_Path_Relative)
						MovePathCursor(X - 24, Y + #TrackBar_Margin + #TrackBar_CursorHeight)
						DrawVectorParagraph(\Items()\Text, 50, TextHeight, #PB_VectorParagraph_Center)
					Next
					
					If \DisplayState
						If \Scale = 1
							Text = Str(\State) + \Unit
						Else
							Text = StrD(\State * \Scale, 1) + \Unit
						EndIf
						
						TextWidth = VectorTextWidth(Text)
						MovePathCursor(\OriginX + Min(Max(#TrackBar_Thickness + Progress - TextWidth * 0.4, 0), \Width - TextWidth), Y + #TrackBar_Margin + #TrackBar_CursorHeight)
						DrawVectorParagraph(Text, 50, TextHeight, #PB_VectorParagraph_Left)
					EndIf
					
					Y + #TrackBar_CursorHeight * 0.5
				Else
					Y = \OriginY + \Height - #TrackBar_CursorHeight - #TrackBar_Margin
					
					ForEach \Items()
						X = Round((\Items()\Position - \Minimum) * Ratio + #TrackBar_Thickness * 0.5 + #TrackBar_Margin, #PB_Round_Nearest)
						
						MovePathCursor(X + 1, Y + 2)
						AddPathLine(0, #TrackBar_IndentWidth, #PB_Path_Relative)
						MovePathCursor(X - 24, Y - TextHeight - #TrackBar_Margin)
						DrawVectorParagraph(\Items()\Text, 50, TextHeight, #PB_VectorParagraph_Center)
					Next
					
					If \DisplayState
						If \Scale = 1
							Text = Str(\State) + \Unit
						Else
							Text = StrD(\State * \Scale, 1) + \Unit
						EndIf
						
						TextWidth = VectorTextWidth(Text)
						MovePathCursor(\OriginX + Min(Max(#TrackBar_Thickness + Progress - TextWidth * 0.4, 0), \Width - TextWidth), Y + #TrackBar_Margin + #TrackBar_CursorHeight)
						DrawVectorParagraph(Text, 50, TextHeight, #PB_VectorParagraph_Left)
					EndIf
					
					Y + #TrackBar_CursorHeight * 0.5
				EndIf
				
				X = \OriginX + #TrackBar_Margin
				
				VectorSourceColor(\ThemeData\ShadeColor[#Warm])
				StrokePath(2)
				AddPathBox(X + #TrackBar_Thickness * 0.5 + Progress, Y - #TrackBar_Thickness * 0.5, Width - #TrackBar_Thickness - Progress, #TrackBar_Thickness)
				AddPathCircle(X + Width - #TrackBar_Thickness * 0.5, Y, #TrackBar_Thickness * 0.5)
				FillPath(#PB_Path_Winding)
				
				VectorSourceColor(\ThemeData\Special3[#Cold])
				AddPathCircle(X + #TrackBar_Thickness * 0.5, Y, #TrackBar_Thickness * 0.5)
				AddPathBox(X + #TrackBar_Thickness * 0.5, Y - #TrackBar_Thickness * 0.5, Progress, #TrackBar_Thickness)
				FillPath(#PB_Path_Winding)
				
				AddPathRoundedBox(X + Progress, Y - #TrackBar_CursorHeight * 0.5, #TrackBar_CursorWidth, #TrackBar_CursorHeight, 3)
			EndIf
			
			VectorSourceColor(\ThemeData\TextColor[#Cold])
			StrokePath(1, #PB_Path_Preserve)
			VectorSourceColor(\ThemeData\Highlight)
			FillPath(#PB_Path_Winding)
		EndWith
		
	EndProcedure
	
	Procedure TrackBar_EventHandler(*GadgetData.TrackBarData, *Event.Event)
		Protected Redraw, CursorX, CursorY, NewState
		
		With *GadgetData
			Select *Event\EventType
				Case #MouseMove ;{
					If \Drag
						If \Vertical
							NewState = Clamp(\Minimum + Round((*Event\MouseY - \DragOffset) / (\Height - #TrackBar_CursorWidth - #TrackBar_Margin * 2) * (\Maximum - \Minimum), #PB_Round_Nearest), \Minimum, \Maximum)
							If \State <> NewState
								\State = NewState
								Redraw = #True
								PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
							EndIf
						Else
							NewState = Clamp(\Minimum + Round((*Event\MouseX - \DragOffset) / (\Width - #TrackBar_CursorWidth - #TrackBar_Margin * 2) * (\Maximum - \Minimum), #PB_Round_Nearest), \Minimum, \Maximum)
							If \State <> NewState
								\State = NewState
								Redraw = #True
								PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
							EndIf
						EndIf
					Else
						If \Vertical
							CursorY = \OriginY + Round((\State - \Minimum) / (\Maximum - \Minimum) * (\Height - #TrackBar_CursorWidth - #TrackBar_Margin * 2), #PB_Round_Nearest) + #TrackBar_Margin
							
							If \TextBlock\HAlign = #HAlignRight
								CursorX = \OriginX + \Width - #TrackBar_CursorHeight - #TrackBar_Margin
							Else
								CursorX = \OriginX + #TrackBar_Margin
							EndIf
							
							If (*Event\MouseX >= CursorX) And (*Event\MouseY >= CursorY) And (*Event\MouseX <= CursorX + #TrackBar_CursorHeight) And (*Event\MouseY <= CursorY + #TrackBar_CursorWidth)
								\OriginalVT\SetGadgetAttribute(\this, #PB_Canvas_Cursor, #PB_Cursor_UpDown)
								\Hover = #True
							Else
								\OriginalVT\SetGadgetAttribute(\this, #PB_Canvas_Cursor, #PB_Cursor_Default)
								\Hover = #False
							EndIf
						Else
							CursorX = \OriginX + Round((\State - \Minimum) / (\Maximum - \Minimum) * (\Width - #TrackBar_CursorWidth - #TrackBar_Margin * 2), #PB_Round_Nearest) + #TrackBar_Margin
							
							If \TextBlock\VAlign = #VAlignBottom
								CursorY = \OriginY + \Height - #TrackBar_CursorHeight - #TrackBar_Margin
							Else
								CursorY = \OriginY + #TrackBar_Margin
							EndIf
							
							If (*Event\MouseX >= CursorX) And (*Event\MouseY >= CursorY) And (*Event\MouseX <= CursorX + #TrackBar_CursorWidth) And (*Event\MouseY <= CursorY + #TrackBar_CursorHeight)
								\OriginalVT\SetGadgetAttribute(\this, #PB_Canvas_Cursor, #PB_Cursor_LeftRight)
								\Hover = #True
							Else
								\OriginalVT\SetGadgetAttribute(\this, #PB_Canvas_Cursor, #PB_Cursor_Default)
								\Hover = #False
							EndIf
						EndIf
					EndIf
					;}
				Case #LeftButtonDown ;{
					If \Hover
						\Drag = #True
						If \Vertical
							\DragOffset = *Event\MouseY - Round((\State - \Minimum) / (\Maximum - \Minimum) * (\Height - #TrackBar_CursorWidth - #TrackBar_Margin * 2), #PB_Round_Nearest)
						Else
							\DragOffset = *Event\MouseX - Round((\State - \Minimum) / (\Maximum - \Minimum) * (\Width - #TrackBar_CursorWidth - #TrackBar_Margin * 2), #PB_Round_Nearest)
						EndIf
					Else
						If \Vertical
							CursorY = \OriginY + Round((\State - \Minimum) / (\Maximum - \Minimum) * (\Height - #TrackBar_CursorWidth), #PB_Round_Nearest)
							
							If *Event\MouseY < CursorY
								NewState = Clamp(\State - Max(Round((\Maximum - \Minimum) * 0.1, #PB_Round_Nearest), 1), \Minimum, \Maximum)
							Else
								NewState = Clamp(\State + Max(Round((\Maximum - \Minimum) * 0.1, #PB_Round_Nearest), 1), \Minimum, \Maximum)
							EndIf
							
						Else
							CursorX = \OriginX + Round((\State - \Minimum) / (\Maximum - \Minimum) * (\Width - #TrackBar_CursorWidth), #PB_Round_Nearest)
							
							If *Event\MouseX < CursorX
								NewState = Clamp(\State - Max(Round((\Maximum - \Minimum) * 0.1, #PB_Round_Nearest), 1), \Minimum, \Maximum)
							Else
								NewState = Clamp(\State + Max(Round((\Maximum - \Minimum) * 0.1, #PB_Round_Nearest), 1), \Minimum, \Maximum)
							EndIf
							
						EndIf
						
						If \State <> NewState
							\State = NewState
							Redraw = #True
							PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
						EndIf
					EndIf
					;}
				Case #LeftButtonUp ;{
					\Drag = #False
					
					;}
			EndSelect
			
			If Redraw
				RedrawObject()
			EndIf
			
		EndWith
		
		ProcedureReturn Redraw
	EndProcedure
	
	Procedure TrackBar_AddGadgetItem(*this.PB_Gadget, Position.l, *Text, ImageID)
		Protected *GadgetData.TrackBarData = *this\vt, ListSize
		
		With *GadgetData
			ListSize = ListSize(\Items())
			
			If ListSize
				ListSize - 1
				ForEach \Items()
					If \Items()\Position = Position
						Break
					ElseIf \Items()\Position > Position
						InsertElement(\Items())
						Break
					ElseIf ListIndex(\Items()) = ListSize
						AddElement(\Items())
					EndIf
				Next
			Else
				AddElement(\Items())
			EndIf
			
			\Items()\Text = PeekGadgetText(*Text)
			\Items()\Position = Position
			
			RedrawObject()
		EndWith
	EndProcedure
	
	Procedure TrackBar_SetText(*this.PB_Gadget, *Text)
		Protected *GadgetData.TrackBarData = *this\vt, Text.s = PeekGadgetText(*Text)
		*GadgetData\Unit = Text
		RedrawObject()
	EndProcedure
	
	Procedure TrackBar_GetAttribute(*this.PB_Gadget, Attribute.l)
		Protected *GadgetData.TrackBarData = *this\vt
		
		Select Attribute
			Case #PB_TrackBar_Minimum
				ProcedureReturn *GadgetData\Minimum
			Case #PB_TrackBar_Maximum
				ProcedureReturn *GadgetData\Maximum
		EndSelect
		
		ProcedureReturn Default_GetAttribute(*this, Attribute)
	EndProcedure
	
	Procedure TrackBar_SetState(*this.PB_Gadget, State)
		Protected *GadgetData.TrackBarData = *this\vt
		
		*GadgetData\State = Clamp(State, *GadgetData\Minimum, *GadgetData\Maximum)
		RedrawObject()
	EndProcedure
	
	Procedure TrackBar_SetAttribute(*this.PB_Gadget, Attribute.l, Value)
		Protected *GadgetData.TrackBarData = *this\vt
		
		With *GadgetData
			Select Attribute
				Case #TrackBar_Scale ;{
					\Scale = 1 / Value
					;}
				Case #PB_TrackBar_Minimum ;{
					If Value < \Maximum
						\Minimum = Value
						\State = Clamp(\State, \Minimum, \Maximum)
					EndIf
					;}
				Case #PB_TrackBar_Maximum ;{
					If Value > \Minimum
						\Maximum = Value
						\State = Clamp(\State, \Minimum, \Maximum)
					EndIf
					;}
				Default ;{
					Default_SetAttribute(IsGadget(\Gadget), Attribute, Value)
					ProcedureReturn	; already redraws
									;}
			EndSelect
		EndWith
		RedrawObject()
	EndProcedure
	
	Procedure TrackBar_Meta(*GadgetData.TrackBarData, *ThemeData, Gadget, x, y, Width, Height, Minimum, Maximum, Flags)
		*GadgetData\ThemeData = *ThemeData
		InitializeObject(TrackBar)
		
		With *GadgetData
			
			\Vertical = Bool(Flags & #Gadget_Vertical)
			\Maximum = Maximum
			\Minimum = Minimum
			\DisplayState = Bool(Flags & #TrackBar_ShowState)
			\Scale = 1
			
			If \Vertical
				\HMargin = 30
				\VMargin = 50
			Else
				\HMargin = 50
				\VMargin = 20
			EndIf
			
			\TextBlock\RequiredHeight = \VMargin * 2
			\TextBlock\RequiredWidth = \HMargin * 2
			\TextBlock\FontID = BoldFont
			
			\VT\AddGadgetItem2 = @TrackBar_AddGadgetItem()
			\VT\SetGadgetText = @TrackBar_SetText()
			\vt\SetGadgetAttribute = @TrackBar_SetAttribute()
			\vt\GetGadgetAttribute = @TrackBar_GetAttribute()
			\vt\SetGadgetState = @TrackBar_SetState()
			
			\SupportedEvent[#LeftClick] = #True
			\SupportedEvent[#LeftButtonDown] = #True
			\SupportedEvent[#LeftButtonUp] = #True
			\SupportedEvent[#MouseLeave] = #True
			\SupportedEvent[#MouseMove] = #True
			\SupportedEvent[#KeyDown] = #True
			\SupportedEvent[#KeyUp] = #True
		EndWith
	EndProcedure
	
	Procedure TrackBar(Gadget, x, y, Width, Height, Minimum, Maximum, Flags = #Default)
		Protected Result, *this.PB_Gadget, *GadgetData.TrackBarData, *ThemeData
		
		If AccessibilityMode
			Result = TrackBarGadget(Gadget, x, y, Width, Height, Minimum, Maximum, Bool(Flags & #Gadget_Vertical) * #PB_TrackBar_Vertical)
		Else
			Result = CanvasGadget(Gadget, x, y, Width, Height, #PB_Canvas_Keyboard)
			
			If Result
				CreateGadgetObject(TrackBarData)
				TrackBar_Meta(*GadgetData, *ThemeData, Gadget, x, y, Width, Height, Minimum, Maximum, Flags)
				
				RedrawObject()
				
			EndIf
		EndIf
		
		ProcedureReturn Result
	EndProcedure
	;}
	
	;{ ProgressBar
	#ProgressBar_MarqueeDelay = 20
	#ProgressBar_MarqueeSpeed = 0.012
	
	Structure ProgressBarData Extends GadgetData
		Minimum.i
		Maximum.i
		Vertical.b
		Marquee.b
		Timer.i
		Phase.d
	EndStructure
	
	Procedure ProgressBar_Redraw(*GadgetData.ProgressBarData)
		Protected Length, Thickness, Radius, Start, Size
		
		With *GadgetData
			If \Vertical
				Length = \Height
				Thickness = \Width
			Else
				Length = \Width
				Thickness = \Height
			EndIf
			Radius = Min(\ThemeData\CornerRadius, Thickness * 0.5)
			
			AddPathRoundedBox(\OriginX, \OriginY, \Width, \Height, Radius)
			ClipPath(#PB_Path_Preserve)
			VectorSourceColor(\ThemeData\ShadeColor[#Warm])
			FillPath()
			
			If \Marquee
				Size = Length * 0.3
				Start = Round(\Phase * (Length + Size), #PB_Round_Nearest) - Size
			ElseIf \Maximum > \Minimum
				Size = Round((\State - \Minimum) / (\Maximum - \Minimum) * Length, #PB_Round_Nearest)
			EndIf
			
			If Size > 0
				If \Enabled
					VectorSourceColor(\ThemeData\Special3[#Cold])
				Else
					VectorSourceColor(\ThemeData\LineColor[#Disabled])
				EndIf
				
				If \Vertical	; fills upward, as PB's does
					AddPathRoundedBox(\OriginX, \OriginY + Length - Start - Size, Thickness, Size, Min(Radius, Size * 0.5))
				Else
					AddPathRoundedBox(\OriginX + Start, \OriginY, Size, Thickness, Min(Radius, Size * 0.5))
				EndIf
				FillPath()
			EndIf
		EndWith
	EndProcedure
	
	Procedure ProgressBar_EventHandler(*GadgetData.ProgressBarData, *Event.Event)
	EndProcedure
	
	Procedure ProgressBar_Marquee(*GadgetData.ProgressBarData, Timer)
		*GadgetData\Phase + #ProgressBar_MarqueeSpeed
		If *GadgetData\Phase > 1
			*GadgetData\Phase - 1
		EndIf
		RedrawObject()
	EndProcedure
	
	Procedure ProgressBar_Clamp(*GadgetData.ProgressBarData)
		With *GadgetData
			If Not \Marquee
				\State = Max(Min(\State, \Maximum), \Minimum)	; the minimum wins an inverted range, as PB's does
			EndIf
		EndWith
	EndProcedure
	
	Procedure ProgressBar_SetState(*this.PB_Gadget, State)
		Protected *GadgetData.ProgressBarData = *this\vt
		
		With *GadgetData
			If State = #PB_ProgressBar_Unknown
				If Not \Marquee
					\Marquee = #True
					\Phase = 0
					\Timer = AddGadgetTimer(*GadgetData, #ProgressBar_MarqueeDelay, @ProgressBar_Marquee())
				EndIf
				\State = State
			Else
				If \Marquee
					\Marquee = #False
					RemoveGadgetTimer(\Timer)
					\Timer = 0
				EndIf
				\State = State
				ProgressBar_Clamp(*GadgetData)
			EndIf
		EndWith
		
		RedrawObject()
	EndProcedure
	
	Procedure ProgressBar_GetAttribute(*this.PB_Gadget, Attribute.l)
		Protected *GadgetData.ProgressBarData = *this\vt
		
		Select Attribute
			Case #PB_ProgressBar_Minimum
				ProcedureReturn *GadgetData\Minimum
			Case #PB_ProgressBar_Maximum
				ProcedureReturn *GadgetData\Maximum
		EndSelect
		
		ProcedureReturn Default_GetAttribute(*this, Attribute)
	EndProcedure
	
	Procedure ProgressBar_SetAttribute(*this.PB_Gadget, Attribute.l, Value)
		Protected *GadgetData.ProgressBarData = *this\vt
		
		With *GadgetData
			Select Attribute
				Case #PB_ProgressBar_Minimum
					\Minimum = Value
				Case #PB_ProgressBar_Maximum
					\Maximum = Value
				Default
					Default_SetAttribute(*this, Attribute, Value)
					ProcedureReturn
			EndSelect
			
			ProgressBar_Clamp(*GadgetData)
		EndWith
		
		RedrawObject()
	EndProcedure
	
	Procedure ProgressBar_ColorType(ColorType)	; PB's front and back colours are the bar and its track
		Select ColorType
			Case #PB_Gadget_FrontColor
				ProcedureReturn #Color_Special3_Cold
			Case #PB_Gadget_BackColor
				ProcedureReturn #Color_Shade_Warm
		EndSelect
		
		ProcedureReturn ColorType
	EndProcedure
	
	Procedure ProgressBar_SetColor(*this.PB_Gadget, ColorType.l, Color)
		Default_SetColor(*this, ProgressBar_ColorType(ColorType), Color)
	EndProcedure
	
	Procedure ProgressBar_GetColor(*this.PB_Gadget, ColorType.l)
		ProcedureReturn Default_GetColor(*this, ProgressBar_ColorType(ColorType))
	EndProcedure
	
	Procedure ProgressBar_Meta(*GadgetData.ProgressBarData, *ThemeData, Gadget, x, y, Width, Height, Minimum, Maximum, Flags)
		*GadgetData\ThemeData = *ThemeData
		InitializeObject(ProgressBar)
		
		With *GadgetData
			\Vertical = Bool(Flags & #Gadget_Vertical)
			\Minimum = Minimum
			\Maximum = Maximum
			\State = Minimum
			
			\VT\SetGadgetState = @ProgressBar_SetState()
			\VT\GetGadgetAttribute = @ProgressBar_GetAttribute()
			\VT\SetGadgetAttribute = @ProgressBar_SetAttribute()
			\VT\GetGadgetColor = @ProgressBar_GetColor()
			\VT\SetGadgetColor = @ProgressBar_SetColor()
			
			If \DefaultEventHandler
				UnbindGadgetEvent(\Gadget, \DefaultEventHandler)
				\DefaultEventHandler = 0
			EndIf
		EndWith
	EndProcedure
	
	Procedure ProgressBar(Gadget, x, y, Width, Height, Minimum, Maximum, Flags = #Default)
		Protected Result, *this.PB_Gadget, *GadgetData.ProgressBarData, *ThemeData
		
		If AccessibilityMode
			Result = ProgressBarGadget(Gadget, x, y, Width, Height, Minimum, Maximum, Bool(Flags & #Gadget_Vertical) * #PB_ProgressBar_Vertical)
		Else
			Result = CanvasGadget(Gadget, x, y, Width, Height)
			
			If Result
				CreateGadgetObject(ProgressBarData)
				ProgressBar_Meta(*GadgetData, *ThemeData, Gadget, x, y, Width, Height, Minimum, Maximum, Flags)
				
				RedrawObject()
			EndIf
		EndIf
		
		ProcedureReturn Result
	EndProcedure
	;}
	
	;{ Combo
	#Combo_Margin = 3
	#Combo_IconMargin = 34
	#Combo_IconWidth = 28
	#Combo_IconHeight = 17
	#Combo_Icon = 8
	#Combo_ItemHeight = 40
	#Combo_ItemMargin = 8
	#Combo_Corner = 4
	
	Structure ComboData Extends GadgetData
		Unfolded.b
		MenuWindow.i
		MenuCanvas.i
		MenuState.i
		*ScrollBar.ScrollBarData
	EndStructure
	
	Procedure Combo_Redraw(*GadgetData.ComboData)
		With *GadgetData
			
			If \Border
				AddPathRoundedBox(\OriginX + 1, \OriginY + 1, \Width - 2, \Height - 2, \ThemeData\CornerRadius, \CornerType)
				VectorSourceColor(\ThemeData\LineColor[Bool(\MouseState Or \Unfolded)])
				StrokePath(2, #PB_Path_Preserve)
			Else
				AddPathRoundedBox(\OriginX, \OriginY, \Width, \Height, \ThemeData\CornerRadius, \CornerType)
			EndIf
			
			VectorSourceColor(\ThemeData\BackColor[Bool(\MouseState Or \Unfolded)])
			FillPath()
			
			VectorSourceColor(\ThemeData\TextColor[\MouseState])
			
			DrawVectorTextBlock(@\TextBlock, \OriginX + #Combo_ItemMargin, \OriginY + \VMargin)
			VectorFont(IconFont)
			VectorSourceColor(\ThemeData\TextColor[#Cold])
			MovePathCursor(\Width - #Combo_IconWidth, (\Height - #Combo_IconHeight) * 0.6)
			
			If \Unfolded
				DrawVectorText(#Glyph_ChevronUp)
			Else
				DrawVectorText(#Glyph_ChevronDown)
			EndIf
			
		EndWith
	EndProcedure
	
	Procedure Combo_EventHandler(*GadgetData.ComboData, *Event.Event)
		Protected Redraw
		
		With *GadgetData
			Select *Event\EventType
				Case #MouseEnter
					\MouseState = #True
					Redraw = #True
					
				Case #MouseLeave
					\MouseState = #Cold
					Redraw = #True
					
				Case #LeftButtonDown
					If \Unfolded
						\Unfolded = #False
						Redraw = #True
					Else
						SetWindowPosPoints(WindowID(\MenuWindow), 0, GadgetX(\Gadget, #PB_Gadget_ScreenCoordinate), GadgetY(\Gadget, #PB_Gadget_ScreenCoordinate) + \Height - #Combo_Corner, 0, 0, #SWP_NOZORDER | #SWP_NOREDRAW | #SWP_NOSIZE)
						HideWindow(\MenuWindow, #False)
						SetActiveGadget(\MenuCanvas)
						\Unfolded = #True
						Redraw = #True
					EndIf
					
			EndSelect
			
			If Redraw
				RedrawObject()
			EndIf
			
		EndWith
		
		ProcedureReturn Redraw
	EndProcedure
	
	Procedure Combo_TimerHandler(*GadgetData.ComboData, Timer)
		RemoveGadgetTimer(Timer)
		If *GadgetData\Unfolded
			*GadgetData\Unfolded = #False
			RedrawObject()
		EndIf
	EndProcedure
	
	Procedure Combo_CountItems(*this.PB_Gadget)
		Protected *GadgetData.ComboData = *this\vt
		ProcedureReturn CountGadgetItems(*GadgetData\MenuCanvas)
	EndProcedure
	
	Procedure Combo_SetItemData(*this.PB_Gadget, Position.l, *Data)
		Protected *GadgetData.ComboData = *this\vt
		SetGadgetItemData(*GadgetData\MenuCanvas, Position, *Data)
	EndProcedure
	
	Procedure Combo_GetItemData(*this.PB_Gadget, Position.l)
		Protected *GadgetData.ComboData = *this\vt
		ProcedureReturn GetGadgetItemData(*GadgetData\MenuCanvas, Position)
	EndProcedure
	
	Procedure Combo_SetItemText(*this.PB_Gadget, Position.l, *Text)
		Protected *GadgetData.ComboData = *this\vt
		With *GadgetData
			If SetGadgetItemText(\MenuCanvas, Position, PeekGadgetText(*Text)) And \State = Position
				\TextBlock\OriginalText = PeekGadgetText(*Text)
				PrepareVectorTextBlock(@\TextBlock)
				RedrawObject()
			EndIf
		EndWith
	EndProcedure
	
	Procedure Combo_WindowHandler()
		Protected Window = EventWindow(), *GadgetData.ComboData = GetProp_(WindowID(Window), "UITK_ComboData")
		
		AddGadgetTimer(*GadgetData, 20, @Combo_TimerHandler())
		HideWindow(*GadgetData\MenuWindow , #True)
	EndProcedure
	
	Procedure Combo_SyncState(*GadgetData.ComboData)	; the field shows whatever the list holds, -1 included
		Protected *SubGadget.PB_Gadget = IsGadget(*GadgetData\MenuCanvas), *VListData.VerticalListData = *SubGadget\vt
		
		If *VListData\State > -1 And SelectElement(*VListData\Items(), *VListData\State)
			*GadgetData\State = *VListData\State
			*GadgetData\TextBlock\OriginalText = *VListData\Items()\Text\OriginalText
			*GadgetData\TextBlock\Image = *VListData\Items()\Text\Image
		Else
			*VListData\State = -1
			*GadgetData\State = -1
			*GadgetData\TextBlock\OriginalText = ""
			*GadgetData\TextBlock\Image = 0
		EndIf
		
		PrepareVectorTextBlock(@*GadgetData\TextBlock)
		*GadgetData\Unfolded = #False
		RedrawObject()
	EndProcedure
	
	Procedure Combo_VListHandler()
		Protected Gadget = EventGadget(), *GadgetData.ComboData = GetProp_(GadgetID(Gadget), "UITK_ComboData")
		
		Combo_SyncState(*GadgetData)
		HideWindow(*GadgetData\MenuWindow , #True)
		PostEvent(#PB_Event_Gadget, *GadgetData\ParentWindow, *GadgetData\Gadget, #PB_EventType_Change)
	EndProcedure
	
	Procedure Combo_Free(*this.PB_Gadget)
		Protected *GadgetData.ComboData = *this\vt
		
		With *GadgetData
			If IsGadget(\MenuCanvas)
				UnbindGadgetEvent(\MenuCanvas, @Combo_VListHandler(), #PB_EventType_Change)
				FreeGadget(\MenuCanvas)
			EndIf
			
			If IsWindow(\MenuWindow)
				UnbindEvent(#PB_Event_DeactivateWindow, @Combo_WindowHandler(), \MenuWindow)
				CloseWindowLater(\MenuWindow)
			EndIf
		EndWith
		
		ProcedureReturn Default_FreeGadget(*this)
	EndProcedure
	
	Procedure Combo_FitMenu(*GadgetData.ComboData)	; the dropdown shows up to 7 rows, then scrolls
		Protected Rows = Min(CountGadgetItems(*GadgetData\MenuCanvas), 7)
		
		ResizeGadget(*GadgetData\MenuCanvas, #PB_Ignore, #PB_Ignore, #PB_Ignore, Rows * #Combo_ItemHeight)
		ResizeWindow(*GadgetData\MenuWindow, #PB_Ignore, #PB_Ignore, #PB_Ignore, Rows * #Combo_ItemHeight + *GadgetData\Border)
	EndProcedure
	
	Procedure Combo_AddItem(*this.PB_Gadget, Position.l, *Text, ImageID, Flag)
		Protected *GadgetData.ComboData = *this\vt, Result
		
		Result = AddGadgetItem(*GadgetData\MenuCanvas, Position, PeekGadgetText(*Text), ImageID, Flag)
		Combo_FitMenu(*GadgetData)
		*GadgetData\State = GetGadgetState(*GadgetData\MenuCanvas)
		
		ProcedureReturn Result
	EndProcedure
	
	Procedure Combo_RemoveItem(*this.PB_Gadget, Position.l)
		Protected *GadgetData.ComboData = *this\vt
		
		If RemoveGadgetItem(*GadgetData\MenuCanvas, Position)
			Combo_FitMenu(*GadgetData)
			Combo_SyncState(*GadgetData)
		EndIf
	EndProcedure
	
	Procedure Combo_SetState(*this.PB_Gadget, State)
		Protected *GadgetData.ComboData = *this\vt
		Protected *SubGadget.PB_Gadget = IsGadget(*GadgetData\MenuCanvas), *VListData.VerticalListData = *SubGadget\vt
		
		If State < 0 Or State >= ListSize(*VListData\Items())
			State = -1
		EndIf
		
		SetGadgetState(*GadgetData\MenuCanvas, State)
		*VListData\State = State
		Combo_SyncState(*GadgetData)
	EndProcedure
	
	Procedure Combo_Resize(*this.PB_Gadget, x.l, y.l, Width.l, Height.l)
		Protected *GadgetData.ComboData = *this\vt
		
		Default_ResizeGadget(*this, x, y, Width, Height)
		ResizeWindow(*GadgetData\MenuWindow, #PB_Ignore, #PB_Ignore, *GadgetData\Width, #PB_Ignore)
		ResizeGadget(*GadgetData\MenuCanvas, #PB_Ignore, #PB_Ignore, *GadgetData\Width - *GadgetData\Border * 2, #PB_Ignore)
	EndProcedure
	
	Procedure Combo_SetColor(*This.PB_Gadget, ColorType.l, Color)
		Protected *GadgetData.ComboData = *this\vt
		Default_SetColor(*This, ColorType, Color)
		
		With *GadgetData
			SetGadgetColor(\MenuCanvas, #Color_Shade_Cold, \ThemeData\BackColor[#Warm])
			SetGadgetColor(\MenuCanvas, #Color_Shade_Warm, \ThemeData\BackColor[#Hot])
			SetGadgetColor(\MenuCanvas, #Color_Shade_Hot, \ThemeData\BackColor[#Hot])
			SetGadgetColor(\MenuCanvas, #Color_Text_Cold, \ThemeData\TextColor[#Cold])
			SetGadgetColor(\MenuCanvas, #Color_Text_Warm, \ThemeData\TextColor[#Warm])
			SetGadgetColor(\MenuCanvas, #Color_Text_Hot, \ThemeData\TextColor[#Hot])
		EndWith
	EndProcedure
	
	Procedure Combo_Meta(*GadgetData.ComboData, *ThemeData, Gadget, x, y, Width, Height, Flags)
		*GadgetData\ThemeData = *ThemeData
		Protected *ListData.VerticalListData, *List.PB_Gadget, GadgetList = UseGadgetList(0)
		InitializeObject(Combo)
		
		With *GadgetData
			*GadgetData\TextBlock\VAlign = #VAlignCenter
			
			\HMargin = #Combo_Margin + \Border
			\VMargin = #Combo_Margin
			
			\TextBlock\Width = Width - \HMargin * 2
			\TextBlock\Height = Height - \VMargin * 2
			
			\MenuState = -1
			\State = -1
			
			\MenuWindow = OpenWindow(#PB_Any, 0, 0, \Width, 0, "", #PB_Window_BorderLess | #PB_Window_Invisible, WindowID(CurrentWindow()))
			SetProp_(WindowID(\MenuWindow), "UITK_ComboData", *GadgetData)
			BindEvent(#PB_Event_DeactivateWindow, @Combo_WindowHandler(), \MenuWindow)
			
			SetWindowColor(\MenuWindow, RGB(Red(\ThemeData\LineColor[#Warm]), Green(\ThemeData\LineColor[#Warm]), Blue(\ThemeData\LineColor[#Warm])))
			
			\MenuCanvas = VerticalList_Popup(\Border, 0, \Width - \Border * 2, \Height)
			SetGadgetAttribute(\MenuCanvas, #Attribute_CornerRadius, 0)
			
			UseGadgetList(GadgetList)
			
			SetProp_(GadgetID(\MenuCanvas), "UITK_ComboData", *GadgetData)
			BindGadgetEvent(\MenuCanvas, @Combo_VListHandler(), #PB_EventType_Change)
			Default_SetAttribute(\this, #Attribute_CornerRadius, 0)
			
			SetGadgetColor(\MenuCanvas, #Color_Shade_Cold, \ThemeData\BackColor[#Warm])
			SetGadgetColor(\MenuCanvas, #Color_Shade_Warm, \ThemeData\BackColor[#Hot])
			SetGadgetColor(\MenuCanvas, #Color_Shade_Hot, \ThemeData\BackColor[#Hot])
			SetGadgetColor(\MenuCanvas, #Color_Text_Cold, \ThemeData\TextColor[#Cold])
			SetGadgetColor(\MenuCanvas, #Color_Text_Warm, \ThemeData\TextColor[#Warm])
			SetGadgetColor(\MenuCanvas, #Color_Text_Hot, \ThemeData\TextColor[#Hot])
			
			\VT\AddGadgetItem2 = @Combo_AddItem()
			\VT\RemoveGadgetItem = @Combo_RemoveItem()
			\VT\SetGadgetState = @Combo_SetState()
			\VT\SetGadgetColor = @Combo_SetColor()
			\VT\ResizeGadget = @Combo_Resize()
			\VT\FreeGadget = @Combo_Free()
			\VT\SetGadgetItemData = @Combo_SetItemData()
			\VT\SetGadgetItemText = @Combo_SetItemText()
			\VT\GetGadgetItemData = @Combo_GetItemData()
			\VT\CountGadgetItems = @Combo_CountItems()
			
			; Enable only the needed events
			\SupportedEvent[#LeftButtonDown] = #True
			\SupportedEvent[#MouseEnter] = #True
			\SupportedEvent[#MouseLeave] = #True
			\SupportedEvent[#KeyDown] = #True
			\SupportedEvent[#KeyUp] = #True
		EndWith
	EndProcedure
	
	Procedure Combo(Gadget, x, y, Width, Height, Flags = #Default)
		Protected Result, *this.PB_Gadget, *GadgetData.ComboData, GadgetList = UseGadgetList(0), *ThemeData
		
		If AccessibilityMode
			Result = ComboBoxGadget(Gadget, x, y, Width, Height)
		Else
			Result = CanvasGadget(Gadget, x, y, Width, Height, #PB_Canvas_Keyboard)
			
			If Result
				CreateGadgetObject(ComboData)
				Combo_Meta(*GadgetData.ComboData, *ThemeData, Gadget, x, y, Width, Height, Flags)
				
				RedrawObject()
				
			EndIf
			
			UseGadgetList(GadgetList)
		EndIf
		
		ProcedureReturn Result
	EndProcedure
	;}
	
	;{ Container
	Structure ContainerData Extends GadgetData
	EndStructure
	
	Procedure Container_Redraw(*GadgetData.ContainerData)
		With *GadgetData
			
			If \Border
				AddPathRoundedBox(\OriginX + 1, \OriginY + 1, \Width - 2, \Height - 2, \ThemeData\CornerRadius, \CornerType)
				VectorSourceColor(*GadgetData\ThemeData\LineColor[#Cold])
				StrokePath(2, #PB_Path_Preserve)
			Else
				AddPathRoundedBox(\OriginX, \OriginY, \Width, \Height, \ThemeData\CornerRadius, \CornerType)
			EndIf
			
			VectorSourceColor(\ThemeData\ShadeColor[#Cold])
			FillPath()
		EndWith
	EndProcedure
	
	Procedure Container_EventHandler(*GadgetData.ContainerData, *Event.Event)
	EndProcedure
	
	Procedure Container_Meta(*GadgetData.ContainerData, *ThemeData, Gadget, x, y, Width, Height, Flags)
		*GadgetData\ThemeData = *ThemeData
		InitializeObject(Container)
		
		UnbindGadgetEvent(*GadgetData\Gadget, *GadgetData\DefaultEventHandler)
		*GadgetData\DefaultEventHandler = 0
	EndProcedure
	
	Procedure Container(Gadget, x, y, Width, Height, Flags = #Default)
		Protected Result, *this.PB_Gadget, *GadgetData.ContainerData, *ThemeData
		
		If AccessibilityMode
			Result = ContainerGadget(Gadget, x, y, Width, Height, Bool(Flags & #Border) * #PB_Container_Single)
		Else
			Result = CanvasGadget(Gadget, x, y, Width, Height, #PB_Canvas_Container)
			
			If Result
				CreateGadgetObject(ContainerData)
				Container_Meta(*GadgetData, *ThemeData, Gadget, x, y, Width, Height, Flags)
				
				RedrawObject()
			EndIf
		EndIf
		
		ProcedureReturn Result
	EndProcedure
	
	Procedure InheritParentColor(Gadget, *ThemeData.Theme)
		Protected Handle, *Parent.PB_Gadget, *ParentData.GadgetData
		
		CompilerIf #PB_Compiler_OS = #PB_OS_Windows
			Handle = GetParent_(GadgetID(Gadget))	; UseGadgetList(0) stays the window's inside a canvas container
		CompilerEndIf
		If Handle = 0 Or FindMapElement(GadgetHandler(), Str(Handle)) = 0
			ProcedureReturn
		EndIf
		*Parent = IsGadget(GadgetHandler())
		If *Parent
			*ParentData = *Parent\vt
			If *ParentData\Redraw = @Container_Redraw()
				*ThemeData\WindowColor = *ParentData\ThemeData\ShadeColor[#Cold]
			EndIf
		EndIf
	EndProcedure
	;}
	
	;{ Radio
	#RadioSize = 20
	
	Structure RadioGroup
		List Items.i()
	EndStructure
	
	Global NewMap RadioGroups.RadioGroup()
	
	Structure RadioData Extends GadgetData
		RadioGroup.s
		HAlign.l
	EndStructure
	
	Procedure Radio_Redraw(*GadgetData.RadioData)
		Protected X, Y, State
		
		With *GadgetData
			If \State
				State = #Hot
			Else
				State = \MouseState
			EndIf
			
			If \Border
				AddPathRoundedBox(\OriginX + 1, \OriginY + 1, \Width - 2, \Height - 2, \ThemeData\CornerRadius, \CornerType)
				VectorSourceColor(\ThemeData\LineColor[\MouseState])
				StrokePath(2, #PB_Path_Preserve)
			Else
				AddPathRoundedBox(\OriginX, \OriginY, \Width, \Height, \ThemeData\CornerRadius, \CornerType)
			EndIf
			
			VectorSourceColor(\ThemeData\BackColor[State])
			ClipPath(#PB_Path_Preserve)
			FillPath()
			
			VectorSourceColor(\ThemeData\TextColor[State])
			
			If \HAlign = #HAlignLeft
				DrawVectorTextBlock(@\TextBlock, X + \HMargin, 0)
				X = \OriginX + \Width - #RadioSize - BorderMargin - \HMargin
			ElseIf \HAlign = #HAlignRight
				DrawVectorTextBlock(@\TextBlock, X + \HMargin, 0)
				X = \OriginX + BorderMargin + \HMargin
			Else
				X = \OriginX + BorderMargin + \HMargin
				DrawVectorTextBlock(@\TextBlock, X + \HMargin + #RadioSize, 0)
			EndIf
			
			Y = Floor(\OriginY + (\Height - #RadioSize) * 0.5)
			
			VectorSourceColor(\ThemeData\FrontColor[\MouseState])
			AddPathCircle(X + #RadioSize * 0.5, Y + #RadioSize * 0.5,#RadioSize * 0.5)
			AddPathCircle(X + #RadioSize * 0.5, Y + #RadioSize * 0.5,#RadioSize * 0.4)
			
			If \State = #True
				AddPathCircle(X + #RadioSize * 0.5, Y + #RadioSize * 0.5,#RadioSize * 0.3)
			EndIf
			
			FillPath()
		EndWith
	EndProcedure
	
	Procedure Radio_EventHandler(*GadgetData.RadioData, *Event.Event)
		Protected Redraw
		
		With *GadgetData
			Select *Event\EventType
				Case #MouseEnter
					\MouseState = #Warm
					Redraw = #True
					
				Case #MouseLeave
					\MouseState = #Cold
					Redraw = #True
					
				Case #LeftClick
					If Not \State
						If \RadioGroup <> ""
							FindMapElement(RadioGroups(), \RadioGroup)
							ForEach RadioGroups()\Items()
								If GetGadgetState(RadioGroups()\Items())
									SetGadgetState(RadioGroups()\Items(), #False)
								EndIf
							Next
						EndIf
						
						\State = #True
						Redraw = #True
						
						PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
					EndIf
					
				Case #KeyDown
					If *Event\Param = #PB_Shortcut_Space
						*Event\EventType = #LeftClick
						Radio_EventHandler(*GadgetData, *Event)
					EndIf
			EndSelect
			
			If Redraw
				RedrawObject()
			EndIf
			
		EndWith
		
		ProcedureReturn Redraw
	EndProcedure
	
	Procedure Radio_Free(*this.PB_Gadget)
		Protected *GadgetData.RadioData = *this\vt
		
		With *GadgetData
			If \RadioGroup
				FindMapElement(RadioGroups(), \RadioGroup)
				ForEach RadioGroups()\Items()
					If RadioGroups()\Items() = \Gadget
						DeleteElement(RadioGroups()\Items())
						Break
					EndIf
				Next
				If ListSize(RadioGroups()\Items()) = 0
					DeleteMapElement(RadioGroups(), \RadioGroup)
				EndIf
			EndIf
			
			ProcedureReturn Default_FreeGadget(*this)
			
		EndWith
	EndProcedure
	
	Procedure Radio_SetState(*This.PB_Gadget, State)
		Protected *GadgetData.RadioData = *this\vt
		
		If Bool(State) = #True And *GadgetData\State = #False And *GadgetData\RadioGroup <> ""
			FindMapElement(RadioGroups(), *GadgetData\RadioGroup)
			ForEach RadioGroups()\Items()
				If GetGadgetState(RadioGroups()\Items())
					SetGadgetState(RadioGroups()\Items(), #False)
				EndIf
			Next
		EndIf
		
		*GadgetData\State = Bool(State)
		RedrawObject()
	EndProcedure
	
	Procedure Radio_Meta(*GadgetData.RadioData, *ThemeData, Gadget, x, y, Width, Height, Text.s, RadioGroup.s, Flags)
		*GadgetData\ThemeData = *ThemeData
		InitializeObject(Radio)
		
		With *GadgetData
			\TextBlock\Width = Width - #RadioSize - BorderMargin * 2
			\TextBlock\Height = Height - BorderMargin * 2
			\TextBlock\OriginalText = Text
			\HMargin = #RadioSize * 0.5 + BorderMargin
			\VMargin = BorderMargin
			\HAlign = \TextBlock\HAlign
			
			If Flags & #HAlignCenter
				\TextBlock\HAlign = #HAlignLeft
			EndIf
			
			\TextBlock\VAlign = #VAlignCenter
			
			PrepareVectorTextBlock(@*GadgetData\TextBlock)
			
			\VT\FreeGadget = @Radio_Free()
			\VT\SetGadgetState = @Radio_SetState()
			
			; Enable only the needed events
			\SupportedEvent[#LeftClick] = #True
			\SupportedEvent[#LeftButtonDown] = #True
			\SupportedEvent[#MouseEnter] = #True
			\SupportedEvent[#MouseLeave] = #True
			\SupportedEvent[#KeyDown] = #True
			\SupportedEvent[#KeyUp] = #True
			
			If RadioGroup <> ""
				If Not FindMapElement(RadioGroups(), RadioGroup)
					AddMapElement(RadioGroups(), RadioGroup)
				EndIf
				AddElement(RadioGroups()\Items())
				RadioGroups()\Items() = Gadget
				\RadioGroup = RadioGroup
			EndIf
			
		EndWith
	EndProcedure
	
	Procedure Radio(Gadget, x, y, Width, Height, Text.s, RadioGroup.s = "", Flags = #Default)
		Protected Result, *this.PB_Gadget, *GadgetData.RadioData, *ThemeData
		
		If AccessibilityMode
			Result = OptionGadget(Gadget, x, y, Width, Height, Text)	; PB groups consecutive OptionGadgets, not names
		Else
			Result = CanvasGadget(Gadget, x, y, Width, Height, #PB_Canvas_Keyboard | (Bool(Flags & #Container) * #PB_Canvas_Container))
			
			If Result
				CreateGadgetObject(RadioData)
				Radio_Meta(*GadgetData, *ThemeData, Gadget, x, y, Width, Height, Text, RadioGroup, Flags)
				
				RedrawObject()
			EndIf
		EndIf
		
		ProcedureReturn Result
	EndProcedure
	;}
	
	;{ Library
	#Library_SectionHeight = 50
	#Library_ItemWidth = 160
	#Library_ItemTextHeight = 20
	#Library_ItemHeight = 110
	#Library_ItemMinimumHMargin = 10
	#Library_ItemVMargin = 15
	
	Structure LibraryData Extends GadgetData
		InternalHeight.l
		VisibleScrollBar.b
		
		*RedrawSection.ItemRedraw
		*RedrawItem.ItemRedraw
		*ScrollBar.ScrollBarData
		
		ItemState.i
		SectionHeight.l
		ItemHeight.l
		ItemWidth.l
		ItemPerLine.l
		ItemMinimumHMargin.l
		ItemHMargin.l
		ItemVMargin.l
		
		DragOriginX.l
		DragOriginY.l
		Drag.b
		DragState.b
		
		List Sections.Library_Section()
		List Items.Library_Item()
	EndStructure
	
	Procedure Library_Redraw(*GadgetData.LibraryData)
		Protected Y, ItemX, ItemY, ItemCount, RowHeight, Skip
		
		With *GadgetData
			
			If \Border
				AddPathRoundedBox(\OriginX + 1, \OriginY + 1, \Width - 2, \Height - 2, \ThemeData\CornerRadius, \CornerType)
				VectorSourceColor(*GadgetData\ThemeData\LineColor[#Cold])
				StrokePath(2, #PB_Path_Preserve)
			Else
				AddPathRoundedBox(\OriginX, \OriginY, \Width, \Height, \ThemeData\CornerRadius, \CornerType)
			EndIf
			
			VectorSourceColor(\ThemeData\ShadeColor[#Cold])
			ClipPath(#PB_Path_Preserve)
			FillPath()
			
			VectorSourceColor(\ThemeData\TextColor[#Cold])
			
			If ListSize(\Sections())
				ForEach \Sections()
					If \ScrollBar\State > Y + \Sections()\Height
						Y + \Sections()\Height
					Else
						Break
					EndIf
				Next
				
				Y - \ScrollBar\State
				
				Repeat 
					If \Sections()\Height
						If \SectionHeight
							\RedrawSection(@\Sections(), \OriginX, Y, \Width, \SectionHeight, 0, \ThemeData)
						EndIf
						ItemY = Y + \SectionHeight
						ItemX = \ItemHMargin
						ItemCount = 0
						RowHeight = \ItemHeight + \ItemVMargin
						Skip = 0
						If ItemY + RowHeight < 0
							Skip = Floor(-ItemY / RowHeight)
							ItemY + Skip * RowHeight
						EndIf
						
						If SelectElement(\Sections()\Items(), Skip * \ItemPerLine)
							Repeat
								\RedrawItem(\Sections()\Items(), ItemX, ItemY, \ItemWidth, \ItemHeight, 0, \ThemeData)
								ItemX + (\ItemHMargin + \ItemWidth)
								ItemCount + 1
								If ItemCount = \ItemPerLine
									ItemY + RowHeight
									ItemCount = 0
									ItemX = \ItemHMargin
									If ItemY > \Height
										Break
									EndIf
								EndIf
							Until Not NextElement(\Sections()\Items())
						EndIf
						
						Y + \Sections()\Height
					EndIf
				Until Not NextElement(\Sections()) Or Y >= \Height
				
				If \VisibleScrollBar
					\ScrollBar\Redraw(\ScrollBar)
				EndIf
			EndIf
		EndWith
	EndProcedure
	
	Procedure Library_RedrawSection(*Section.Library_Section, X, Y, Width, Height, State, *Theme.Theme)
		DrawVectorTextBlock(@*Section\Text, X + 20, Y)
	EndProcedure
	
	Procedure Library_RedrawItem(*Item.Library_Item, X, Y, Width, Height, State, *Theme.Theme)
		Protected TextHeight = Height - *Item\Text\Height
		With *Item
			MovePathCursor(X + \ImageX, Y + \ImageY)
			DrawImageInPoints(\ImageID)
			
			DrawVectorTextBlock(@\Text, X, Y + TextHeight + 2)
			
			If \HoverState
				AddPathBox(X, Y, Width, TextHeight)
				VectorSourceColor(SetAlpha($FFFFFF, 35))
				FillPath()
				VectorSourceColor(*Theme\TextColor[#Cold])
			EndIf
			
			If \Selected
				AddPathBox(X - 0.5, Y - 0.5, Width + 1, TextHeight + 1)
				VectorSourceColor(*Theme\Special3[#Cold])
				StrokePath(3)
				VectorSourceColor(*Theme\TextColor[#Cold])
			EndIf
			
		EndWith
	EndProcedure
	
	Procedure Library_UpdateScrollBar(*GadgetData.LibraryData)
		With *GadgetData
			If \InternalHeight > \Height
				\VisibleScrollBar = #True
				ScrollBar_SetAttribute_Meta(\ScrollBar, #ScrollBar_Maximum, \InternalHeight)
			Else
				\VisibleScrollBar = #False
				ScrollBar_SetState_Meta(\ScrollBar, 0)
			EndIf
		EndWith
	EndProcedure
	
	Procedure Library_Layout(*GadgetData.LibraryData)
		With *GadgetData
			\ItemPerLine = Floor((\Width - \ItemMinimumHMargin) / (\ItemWidth + \ItemMinimumHMargin))
			If \ItemPerLine < 1	; 0 would divide-by-zero in AddItem
				\ItemPerLine = 1
			EndIf
			\ItemHMargin = Floor((\Width - \ItemPerLine * \ItemWidth) / (\ItemPerLine + 1))
			If \ItemHMargin < 0
				\ItemHMargin = 0
			EndIf
			
			\InternalHeight = 0
			ForEach \Sections()
				If ListSize(\Sections()\Items())
					\Sections()\Height = \SectionHeight + Round(ListSize(\Sections()\Items()) / \ItemPerLine, #PB_Round_Up) * (\ItemVMargin + \ItemHeight)
				Else
					\Sections()\Height = 0
				EndIf
				\InternalHeight + \Sections()\Height
			Next
			
			Library_UpdateScrollBar(*GadgetData)
		EndWith
	EndProcedure
	
	Procedure Library_AddColumn(*This.PB_Gadget, Position.l, *Text, Width.l)
		Protected *GadgetData.LibraryData = *this\vt, *NewSection.Library_Section
		
		With *GadgetData
			If Position > -1 And Position < ListSize(\Sections())
				SelectElement(\Sections(), Position)
				*NewSection = InsertElement(\Sections())
			Else
				LastElement(\Sections())
				*NewSection = AddElement(\Sections())
			EndIf
			
			*NewSection\Text\OriginalText = PeekGadgetText(*Text)
			*NewSection\Text\LineLimit = 1
			*NewSection\Text\FontID = \TextBlock\FontID
			*NewSection\Text\FontScale = 20
			*NewSection\Text\VAlign = #VAlignCenter
			
			*NewSection\Text\Width = \Width - #VerticalList_Margin * 2
			*NewSection\Text\Height = \SectionHeight
			*NewSection\Text\VAlign = #VAlignCenter
			
			PrepareVectorTextBlock(@*NewSection\Text)
			
			ChangeCurrentElement(\Sections(), *NewSection)
			Position = ListIndex(\Sections())
		EndWith
		
		ProcedureReturn Position
	EndProcedure
	
	Procedure Library_AddItem(*This.PB_Gadget, Position.l, *Text, ImageID, Flags.l)	; .l: PB's vtable passes these as 32-bit ints
		Protected *GadgetData.LibraryData = *this\vt, *NewItem.Library_Item, HBitmap.UITK_BitmapInfo
		
		With *GadgetData
			If ListSize(\Sections()) = 0
				ProcedureReturn -1
			EndIf
			
			LastElement(\Items())
			*NewItem = AddElement(\Items())
			
			*NewItem\ImageID = ImageID
			*NewItem\Text\OriginalText = PeekGadgetText(*Text)
			*NewItem\Text\LineLimit = 1
			*NewItem\Text\FontID = \TextBlock\FontID
			*NewItem\Text\Width = \ItemWidth
			*NewItem\Text\Height = #Library_ItemTextHeight
			*NewItem\Text\VAlign = #VAlignTop
			*NewItem\Text\HAlign = #HAlignLeft
			
			PrepareVectorTextBlock(@*NewItem\Text)
			
			UITK_GetImageSize(*NewItem\ImageID, @HBitmap)
			
			*NewItem\ImageWidth = HBitmap\bmWidth
			*NewItem\ImageHeight = HBitmap\bmHeight
			*NewItem\ImageX = (\ItemWidth - HBitmap\bmWidth) * 0.5
			*NewItem\ImageY = (\ItemHeight - *NewItem\Text\Height - HBitmap\bmHeight) * 0.5
			
			If Flags > -1 And Flags < ListSize(\Sections())
				SelectElement(\Sections(), Flags)
			Else
				LastElement(\Sections())
			EndIf
			
			*NewItem\Section = @\Sections()
			
			If Position > -1 And SelectElement(\Sections()\Items(), Position)
				InsertElement(\Sections()\Items())
			Else
				LastElement(\Sections()\Items())
				AddElement(\Sections()\Items())
			EndIf
			
			\Sections()\Items() = *NewItem
			
			If (ListSize(\Sections()\Items()) - 1) % \ItemPerLine = 0
				If ListSize(\Sections()\Items()) = 1
					\Sections()\Height + \SectionHeight
					\InternalHeight + \SectionHeight
				EndIf
				\Sections()\Height + (\ItemVMargin + \ItemHeight)
				\InternalHeight + (\ItemVMargin + \ItemHeight)
				
				Library_UpdateScrollBar(*GadgetData)
				
			EndIf
			
			Position = ListIndex(\Items())
			
		EndWith
		
		RedrawObject()
		
		ProcedureReturn Position
	EndProcedure
	
	Procedure Library_EventHandler(*GadgetData.LibraryData, *Event.Event)
		Protected Redraw, NewItem = -1, ItemRow, Image
		Protected *DraggedItem.Library_Item, *DragSection.Library_Section, InSection, SectionY, CellX, CellY
		
		With *GadgetData
			Select *Event\EventType
				Case #MouseMove ;{
					If \DragState = #Drag_None
						If \VisibleScrollBar And (*Event\MouseX >= \ScrollBar\OriginX Or \ScrollBar\Drag = #True)
							Redraw = ScrollBar_EventHandler(\ScrollBar, *Event)
						ElseIf \ScrollBar\MouseState
							\ScrollBar\MouseState = #False
							Redraw = #True
						EndIf
						
						If Not \ScrollBar\MouseState
							If ListSize(\Sections())
								*Event\MouseY + \ScrollBar\State
								ForEach \Sections()
									If *Event\MouseY > \Sections()\Height
										*Event\MouseY - \Sections()\Height
									Else
										If *Event\MouseY > \SectionHeight
											*Event\MouseY - \SectionHeight
											If (*Event\MouseY % (\ItemHeight + \ItemVMargin ) < \ItemHeight - #Library_ItemTextHeight) And(*Event\MouseX % (\ItemHMargin + \ItemWidth) > \ItemHMargin)
												If SelectElement(\Sections()\Items(), Floor(*Event\MouseY / (\ItemHeight + \ItemVMargin )) * \ItemPerLine + Floor(*Event\MouseX / (\ItemHMargin + \ItemWidth)))
													ChangeCurrentElement(\Items(), \Sections()\Items())
													NewItem = ListIndex(\Items())
												EndIf
											EndIf
										EndIf
										Break
									EndIf
								Next
							EndIf
						EndIf
						
						If \ItemState <> NewItem
							If NewItem > -1
								\Items()\HoverState = #True
							EndIf
							If \ItemState > -1 And SelectElement(\Items(), \ItemState)
								\Items()\HoverState = #False
							EndIf
							\ItemState = NewItem
							Redraw = #True
						EndIf
					ElseIf \DragState = #Drag_Init
						If Abs(\DragOriginX - *Event\MouseX) > 7 Or Abs(\DragOriginY - *Event\MouseY) > 7
							SelectElement(\Items(), \State)
							
							; Resolve the dragged item's on-screen cell so the preview keeps the grabbed point under the cursor.
							*DraggedItem = @\Items()
							*DragSection = \Items()\Section
							SectionY = -\ScrollBar\State
							ForEach \Sections()
								If @\Sections() = *DragSection
									Break
								EndIf
								SectionY + \Sections()\Height
							Next
							
							InSection = 0
							ForEach *DragSection\Items()
								If *DragSection\Items() = *DraggedItem
									Break
								EndIf
								InSection + 1
							Next
							
							ItemRow = InSection / \ItemPerLine
							CellX = \ItemHMargin + (InSection % \ItemPerLine) * (\ItemHMargin + \ItemWidth)
							CellY = SectionY + \SectionHeight + ItemRow * (\ItemHeight + \ItemVMargin)
							
							AdvancedDragPrivate(#Drag_LibraryItem, \Items()\ImageID, CellX + \Items()\ImageX - \DragOriginX, CellY + \Items()\ImageY - \DragOriginY)
							\DragState = #Drag_None
						EndIf
					EndIf
					;}
				Case #MouseLeave ;{
					If \ScrollBar\MouseState
						Redraw = ScrollBar_EventHandler(\ScrollBar, *Event)
					EndIf
					
					If \ItemState > -1
						If SelectElement(\Items(), \ItemState)
							\Items()\HoverState = #False
						EndIf
						\ItemState = -1
						Redraw = #True
					EndIf
					;}
				Case #LeftButtonDown ;{
					If \ScrollBar\MouseState
						Redraw = ScrollBar_EventHandler(\ScrollBar, *Event)
					ElseIf \ItemState > -1 And \ItemState < ListSize(\Items())
						If \State > -1 And SelectElement(\Items(), \State)
							\Items()\Selected = #False
						EndIf
						\State = \ItemState
						
						SelectElement(\Items(), \State)
						\Items()\Selected = #True
						Redraw = #True
						
						If \Drag
							\DragState = #Drag_Init
							\DragOriginX = *Event\MouseX
							\DragOriginY = *Event\MouseY
						EndIf
					EndIf
					;}
				Case #LeftButtonUp ;{
					If \ScrollBar\Drag
						Redraw = ScrollBar_EventHandler(\ScrollBar, *Event)
					EndIf
					\DragState = #Drag_None
					;}
				Case #LeftClick ;{
								; A completed click confirms the press-time selection: post Change
								; like Tab/ToolBar. Posting at PRESS time instead made every drag
								; start fire the event too (the press arms the drag); after a real
								; drag the OS consumes the release, so no click ever arrives here —
								; the event is click-only by construction.
					If \ItemState > -1
						PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
					EndIf
					;}
				Case #MouseWheel	  ;{
					If \VisibleScrollBar
						Redraw = ScrollBar_SetState_Meta(\ScrollBar, \ScrollBar\State - *Event\Param * \ItemHeight * 0.5)
						*Event\EventType = #MouseMove
						Redraw = Bool(Not Library_EventHandler(*GadgetData, *Event))
					EndIf
					;}
			EndSelect
			
			If Redraw
				RedrawObject()
			EndIf
		EndWith
		
		ProcedureReturn Redraw
	EndProcedure
	
	Procedure Library_RemoveItem(*This.PB_Gadget, Position.l)
		Protected *GadgetData.LibraryData = *this\vt
		
		With *GadgetData
			If Position > -1 And Position < ListSize(\Items())
				
				\State = IndexAfterRemove(\State, Position)
				
				If \ItemState > -1
					SelectElement(\Items(), \ItemState)
					\Items()\HoverState = #False
					\ItemState = -1
				EndIf
				
				SelectElement(\Items(), Position)
				ChangeCurrentElement(\Sections(), \Items()\Section)
				
				ForEach \Sections()\Items()
					If \Sections()\Items() = @\Items()
						DeleteElement(\Sections()\Items())
						Break
					EndIf
				Next
				
				DeleteElement(\Items())
				
				If ListSize(\Sections()\Items()) % \ItemPerLine = 0
					If ListSize(\Sections()\Items()) = 0
						\InternalHeight - \Sections()\Height
						\Sections()\Height = 0
					Else
						\Sections()\Height - (\ItemVMargin + \ItemHeight)
						\InternalHeight - (\ItemVMargin + \ItemHeight)
					EndIf
					
					Library_UpdateScrollBar(*GadgetData)
					
				EndIf
				
				RedrawObject()
			EndIf
		EndWith
	EndProcedure
	
	Procedure Library_ClearItems(*This.PB_Gadget)
		Protected *GadgetData.LibraryData = *this\vt
		
		With *GadgetData
			ClearList(\Items())
			ForEach \Sections()	; the sections stay, like a ListIcon's columns
				ClearList(\Sections()\Items())
				\Sections()\Height = 0
			Next
			
			\State = -1
			\ItemState = -1
			\DragState = #Drag_None
			\InternalHeight = 0
			\VisibleScrollBar = #False
			\ScrollBar\State = 0
			
			RedrawObject()
		EndWith
		
	EndProcedure
	
	Procedure Library_Resize(*this.PB_Gadget, x.l, y.l, Width.l, Height.l)
		Protected *GadgetData.LibraryData = *this\vt
		
		*this\VT = *GadgetData\OriginalVT
		ResizeGadget(*GadgetData\Gadget, x, y, Width, Height)
		*this\VT = *GadgetData
		
		With *GadgetData
			\Width = GadgetWidth(\Gadget)
			\Height = GadgetHeight(\Gadget)
			
			ScrollBar_ResizeMeta(\ScrollBar, \Width - #VerticalList_ToolbarThickness - \Border - 1, \Border + 1, #VerticalList_ToolbarThickness, \Height - \Border * 2 - 2)
			ScrollBar_SetAttribute_Meta(\ScrollBar, #ScrollBar_PageLength, \Height)
			Library_Layout(*GadgetData)
			
		EndWith
		
		RedrawObject()
	EndProcedure
	
	Procedure Library_CountItem(*This.PB_Gadget)
		Protected *GadgetData.LibraryData = *this\vt
		
		ProcedureReturn ListSize(*GadgetData\Items())
	EndProcedure
	
	;Setters
	Procedure Library_SetItemData(*this.PB_Gadget, Position.l, *Data)
		Protected *GadgetData.LibraryData = *this\vt
		
		If Position > -1 And Position < ListSize(*GadgetData\Items())
			SelectElement(*GadgetData\Items(), Position)
			*GadgetData\Items()\Data = *Data
			
			RedrawObject()
		EndIf
	EndProcedure
	
	Procedure Library_SetItemText(*this.PB_Gadget, Position.l, *Text)
		Protected *GadgetData.LibraryData = *this\vt
		
		If Position > -1 And Position < ListSize(*GadgetData\Items())
			SelectElement(*GadgetData\Items(), Position)
			*GadgetData\Items()\Text\OriginalText = PeekGadgetText(*Text)
			PrepareVectorTextBlock(@*GadgetData\Items()\Text)
			
			RedrawObject()
		EndIf
	EndProcedure
	
	Procedure Library_SetAttribute(*This.PB_Gadget, Attribute.l, Value)
		Protected *GadgetData.LibraryData = *this\vt
		
		With *GadgetData
			Select Attribute
				Case #Attribute_Library_SectionHeight
					\SectionHeight = Value
					BeginMeasuring()
					ForEach \Sections()
						\Sections()\Text\Height = \SectionHeight
						PrepareVectorTextBlock(@\Sections()\Text)
					Next
					EndMeasuring()
					Library_Layout(*GadgetData)
				Case #Attribute_Library_ItemWidth
					\ItemWidth = Value
					BeginMeasuring()
					ForEach \Items()
						\Items()\Text\Width = \ItemWidth
						\Items()\ImageX = (\ItemWidth - \Items()\ImageWidth) * 0.5
						PrepareVectorTextBlock(@\Items()\Text)
					Next
					EndMeasuring()
					Library_Layout(*GadgetData)
				Default
					Default_SetAttribute(IsGadget(\Gadget), Attribute, Value)
					ProcedureReturn	; already redraws
			EndSelect
			
			RedrawObject()
		EndWith
	EndProcedure
	
	;Getters
	Procedure Library_GetItemData(*this.PB_Gadget, Position.l)
		Protected *GadgetData.LibraryData = *this\vt, *Result
		
		If Position > -1 And SelectElement(*GadgetData\Items(), Position)
			*Result = *GadgetData\Items()\Data
		EndIf
		
		ProcedureReturn *Result
	EndProcedure
	
	Procedure Library_GetItemImage(*this.PB_Gadget, Position)
		Protected *GadgetData.LibraryData = *this\vt
		With *GadgetData
			If Position > -1 And Position < ListSize(\Items())
				SelectElement(\Items(), Position)
				
				ProcedureReturn \Items()\Text\Image
			EndIf
		EndWith
	EndProcedure
	
	
	Procedure Library_FreeGadget(*this.PB_Gadget)
		Protected *GadgetData.LibraryData = *this\vt
		
		FreeStructureX(*GadgetData\ScrollBar)
		
		ProcedureReturn Default_FreeGadget(*this)
	EndProcedure
	
	Procedure Library_Meta(*GadgetData.LibraryData, *ThemeData, Gadget, x, y, Width, Height, Flags, *CustomItem)
		*GadgetData\ThemeData = *ThemeData
		InitializeObject(Library)
		
		With *GadgetData
			
			AllocateStructureX(\ScrollBar, ScrollBarData)
			ScrollBar_Meta(\ScrollBar, *ThemeData, - 1, Width - #VerticalList_ToolbarThickness - \Border - 1, \Border + 1, #VerticalList_ToolbarThickness, Height - \Border * 2 - 2, 0, \InternalHeight, Height , #Gadget_Vertical)
			\RedrawSection = @Library_RedrawSection()
			If *CustomItem
				\RedrawItem = *CustomItem 
			Else
				\RedrawItem = @Library_RedrawItem() 
			EndIf
			\SectionHeight = #Library_SectionHeight
			\ItemWidth = #Library_ItemWidth
			\ItemHeight = #Library_ItemHeight
			\ItemMinimumHMargin = #Library_ItemMinimumHMargin
			\ItemVMargin = #Library_ItemVMargin
			\ItemState = -1
			\State = -1
			
			\Drag = Bool(Flags & #Drag)
			
			\Width = Width		; Only Resize used to set these, so the per-line math
			\Height = Height	; below ran on width 0 until the first resize
			\ItemPerLine = Floor((\Width - \ItemMinimumHMargin) / (\ItemWidth + \ItemMinimumHMargin))
			If \ItemPerLine < 1	; 0 would divide-by-zero in AddItem
				\ItemPerLine = 1
			EndIf
			\ItemHMargin = Floor((\Width - \ItemPerLine * \ItemWidth) / (\ItemPerLine + 1))
			If \ItemHMargin < 0
				\ItemHMargin = 0
			EndIf
			
			\VT\AddGadgetColumn = @Library_AddColumn()
			\VT\AddGadgetItem3 = @Library_AddItem()
			\VT\RemoveGadgetItem = @Library_RemoveItem()
			\VT\ClearGadgetItemList = @Library_ClearItems()
			\VT\ResizeGadget = @Library_Resize()
			
			\VT\SetGadgetItemData = @Library_SetItemData()
			\VT\SetGadgetItemText = @Library_SetItemText()
			\VT\SetGadgetAttribute = @Library_SetAttribute()
			
			\VT\GetGadgetItemData = @Library_GetItemData()
			\VT\GetGadgetItemImage = @Library_GetItemImage()
			\VT\CountGadgetItems = @Library_CountItem()
			\VT\FreeGadget = @Library_FreeGadget()
			
			; Enable only the needed events
			\SupportedEvent[#MouseWheel] = #True
			\SupportedEvent[#MouseLeave] = #True
			\SupportedEvent[#MouseMove] = #True
			\SupportedEvent[#LeftButtonDown] = #True
			\SupportedEvent[#LeftButtonUp] = #True
			\SupportedEvent[#LeftClick] = #True
			\SupportedEvent[#LeftDoubleClick] = #True
			\SupportedEvent[#KeyDown] = #True
		EndWith
	EndProcedure
	
	Procedure Library(Gadget, x, y, Width, Height, Flags = #Default, *CustomItem = #False)
		Protected Result, *this.PB_Gadget, *GadgetData.LibraryData, *ThemeData
		
		Result = CanvasGadget(Gadget, x, y, Width, Height, #PB_Canvas_Keyboard)
		
		If Result
			CreateGadgetObject(LibraryData)
			Library_Meta(*GadgetData, *ThemeData, Gadget, x, y, Width, Height, Flags, *CustomItem)
			
			RedrawObject()
		EndIf
		
		ProcedureReturn Result
	EndProcedure
	;}
	
	;{ Property box
	#PropertyBox_MarginWidth = 28
	#PropertyBox_ColumnWidth = 125
	#PropertyBox_ItemHeight = 19
	#PropertyBox_ValueMargin = 4			; horizontal inset of the value cell from the divider and the right edge
	#PropertyBox_CellInset = 3				; vertical inset of the checkbox / colour swatch inside a row
	#PropertyBox_FontEllipsisWidth = 14		; space kept clear at the right of a Font row for its "..."
	#PropertyBox_ArrowWidth = 16			; each of a row's two arrows, at the right end of its value cell
	
	Structure PropertyBox_Item
		Text.Text							; label (left column)
		Type.l								; #PropertyBox_* row type
		Value.Text							; prepared display text for the value cell (Text / TextNumerical content, or the selected Combo option)
		State.q								; CheckBox tri-state / Color (stored the way ColorPicker does) / Combo selected index
		Options.s							; Combo: newline-delimited option list
		FontName.s							; Font: family, kept apart from Value's "name, size" display text
		FontSize.l							; Font: point size
		FontStyle.l							; Font: #PB_Font_* bits
		Arrows.b							; the left and right arrows at the end of the value cell
		ArrowsEnabled.b						; which of them can be clicked: 1 the left, 2 the right
		Map OptionImage.i()					; Combo: an image beside an option, by its index
	EndStructure
	
	Structure PropertyBoxData Extends GadgetData
		InternalHeight.l
		ItemHeight.l
		MarginWidth.l
		ColumnWidth.l
		VisibleScrollBar.b
		Editing.b							; a Text / TextNumerical value is currently being edited inline
		EditItem.l							; index of the row being edited
		EditNumeric.b						; that row is a TextNumerical (input is filtered to numbers)
		EditCursor.b						; last cursor pushed onto the canvas (I-beam over the editor)
		*String.StringData					; shared inline String editor (meta gadget, repositioned onto the active row)
		ComboPopupWindow.i					; shared dropdown popup for Combo cells (borderless window + VerticalList)
		ComboPopupList.i
		ColorPopupWindow.i					; shared popup for Color cells (borderless window + ColorPicker)
		ColorPopupPicker.i
		PopupItem.l							; row a popup is currently editing
		*ArrowItem.PropertyBox_Item			; the row whose arrow is under the pointer
		ArrowSide.l							; and which: -1 the left, 1 the right, 0 none
		*ScrollBar.ScrollBarData
		List Items.PropertyBox_Item()
	EndStructure
	
	Declare PropertyBox_CommitEdit(*GadgetData.PropertyBoxData)
	
	Procedure PropertyBox_ValueWidth(*GadgetData.PropertyBoxData)
		ProcedureReturn *GadgetData\Width - *GadgetData\ColumnWidth - *GadgetData\MarginWidth - #PropertyBox_ValueMargin * 2 - (Bool(*GadgetData\VisibleScrollBar) * #VerticalList_ToolbarThickness)
	EndProcedure
	
	Procedure PropertyBox_ItemValueWidth(*GadgetData.PropertyBoxData, *Item.PropertyBox_Item)	; the value cell less the row's arrows
		ProcedureReturn PropertyBox_ValueWidth(*GadgetData) - Bool(*Item\Arrows) * #PropertyBox_ArrowWidth * 2
	EndProcedure
	
	Procedure PropertyBox_ArrowAt(*GadgetData.PropertyBoxData, *Item.PropertyBox_Item, X)	; -1 or 1 for the row's arrow at X, 0 for none
		Protected Right
		
		With *GadgetData
			If *Item\Arrows
				Right = \OriginX + \MarginWidth + \ColumnWidth + #PropertyBox_ValueMargin + PropertyBox_ValueWidth(*GadgetData)
				If X >= Right - #PropertyBox_ArrowWidth * 2 And X < Right + #PropertyBox_ValueMargin
					If X < Right - #PropertyBox_ArrowWidth
						ProcedureReturn -1
					EndIf
					ProcedureReturn 1
				EndIf
			EndIf
		EndWith
	EndProcedure
	
	Procedure PropertyBox_DrawArrows(*GadgetData.PropertyBoxData, *Item.PropertyBox_Item, X, Y)
		Protected Side, Center.d, Middle.d = Y + *GadgetData\ItemHeight * 0.5
		
		With *GadgetData
			For Side = -1 To 1 Step 2
				Center = X + #PropertyBox_ArrowWidth * (0.5 + Bool(Side > 0))
				If *Item\ArrowsEnabled & (1 << Bool(Side > 0)) = 0
					VectorSourceColor(\ThemeData\TextColor[#Disabled])
				ElseIf \ArrowItem = *Item And \ArrowSide = Side
					AddPathRoundedBox(Center - #PropertyBox_ArrowWidth * 0.5 + 1, Y + #PropertyBox_CellInset, #PropertyBox_ArrowWidth - 2, \ItemHeight - #PropertyBox_CellInset * 2, 2)
					VectorSourceColor(\ThemeData\ShadeColor[#Hot])
					FillPath()
					VectorSourceColor(\ThemeData\TextColor[#Hot])
				Else
					VectorSourceColor(\ThemeData\TextColor[#Cold])
				EndIf
				MovePathCursor(Center - 2.5 * Side, Middle - 4)
				AddPathLine(Center + 2.5 * Side, Middle)
				AddPathLine(Center - 2.5 * Side, Middle + 4)
				ClosePath()
				FillPath()
			Next
		EndWith
	EndProcedure
	
	Procedure PropertyBox_PrepareValue(*GadgetData.PropertyBoxData, *Item.PropertyBox_Item)
		With *Item
			\Value\FontID = *GadgetData\TextBlock\FontID
			\Value\Height = *GadgetData\ItemHeight
			\Value\Width = PropertyBox_ItemValueWidth(*GadgetData, *Item)
			
			; A font summary can be long ("Georgia, 18 Bold Italic"), so keep it clear of the
			; ellipsis rather than letting it run underneath.
			If \Type = #PropertyBox_Font
				\Value\Width - #PropertyBox_FontEllipsisWidth
			EndIf
			\Value\VAlign = #VAlignCenter
			\Value\LineLimit = 1
			
			; Combo shows the currently selected option, Font a "family, size" summary; the others
			; display their own text verbatim.
			If \Type = #PropertyBox_Combo
				\Value\OriginalText = StringField(\Options, \State + 1, #LF$)
				\Value\Image = 0
				If FindMapElement(\OptionImage(), Str(\State))
					\Value\Image = \OptionImage()
				EndIf
			ElseIf \Type = #PropertyBox_Font
				If \FontName
					\Value\OriginalText = \FontName + ", " + Str(\FontSize)
					If \FontStyle & #PB_Font_Bold
						\Value\OriginalText + " Bold"
					EndIf
					If \FontStyle & #PB_Font_Italic
						\Value\OriginalText + " Italic"
					EndIf
				Else
					\Value\OriginalText = ""
				EndIf
			EndIf
			
			PrepareVectorTextBlock(@\Value)
		EndWith
	EndProcedure
	
	Procedure PropertyBox_DrawValue(*GadgetData.PropertyBoxData, *Item.PropertyBox_Item, ValueX, Y)
		Protected CellSize = *GadgetData\ItemHeight - #PropertyBox_CellInset * 2, CellY = Y + #PropertyBox_CellInset, Center
		
		With *GadgetData
			Select *Item\Type
				Case #PropertyBox_CheckBox ;{ Same glyph as the standalone CheckBox gadget
					VectorSourceColor(\ThemeData\FrontColor[#Cold])
					AddPathBox(ValueX, CellY, CellSize, CellSize)
					AddPathBox(ValueX + CellSize * 0.1, CellY + CellSize * 0.1, CellSize * 0.8, CellSize * 0.8)
					
					If *Item\State = #True
						AddPathBox(ValueX + CellSize, CellY, CellSize * -0.25, CellSize * 0.1)
						AddPathBox(ValueX + CellSize * 0.9, CellY + CellSize * 0.1, CellSize * 0.1, CellSize * 0.25)
						FillPath()
						
						VectorSourceColor(\ThemeData\FrontColor[#Cold])
						MovePathCursor(ValueX + CellSize * 0.2, CellY + CellSize * 0.4)
						AddPathLine(CellSize * 0.28, CellSize * 0.28, #PB_Path_Relative)
						AddPathLine(CellSize * 0.5, -CellSize * 0.7, #PB_Path_Relative)
						StrokePath(2)
					Else
						FillPath()
						If *Item\State = #PB_Checkbox_Inbetween
							AddPathBox(ValueX + CellSize * 0.25, CellY + CellSize * 0.25, CellSize * 0.5, CellSize * 0.5)
							VectorSourceColor(\ThemeData\FrontColor[#Cold])
							FillPath()
						EndIf
					EndIf
					;}
				Case #PropertyBox_Color ;{ Swatch filling the value cell
					AddPathRoundedBox(ValueX, CellY, PropertyBox_ItemValueWidth(*GadgetData, *Item), CellSize, 2)
					VectorSourceColor(SetAlpha(*Item\State, 255))
					FillPath(#PB_Path_Preserve)
					VectorSourceColor(\ThemeData\LineColor[#Cold])
					StrokePath(1)
					;}
				Case #PropertyBox_Combo ;{ Selected option + a downward chevron
					VectorSourceColor(\ThemeData\TextColor[#Cold])
					DrawVectorTextBlock(@*Item\Value, ValueX, Y - 2)
					
					Center = Y + *GadgetData\ItemHeight * 0.5
					MovePathCursor(ValueX + PropertyBox_ItemValueWidth(*GadgetData, *Item) - 8, Center - 2)
					AddPathLine(6, 0, #PB_Path_Relative)
					AddPathLine(-3, 4, #PB_Path_Relative)
					ClosePath()
					FillPath()
					;}
				Case #PropertyBox_Font ;{ "family, size" plus an ellipsis, the usual "this opens a dialog" hint
					VectorSourceColor(\ThemeData\TextColor[#Cold])
					DrawVectorTextBlock(@*Item\Value, ValueX, Y - 2)
					
					Center = Y + *GadgetData\ItemHeight * 0.5
					AddPathCircle(ValueX + PropertyBox_ItemValueWidth(*GadgetData, *Item) - 9, Center + 1, 1)
					AddPathCircle(ValueX + PropertyBox_ItemValueWidth(*GadgetData, *Item) - 5, Center + 1, 1)
					AddPathCircle(ValueX + PropertyBox_ItemValueWidth(*GadgetData, *Item) - 1, Center + 1, 1)
					FillPath()
					;}
				Default ;{ Text / TextNumerical
					VectorSourceColor(\ThemeData\TextColor[#Cold])
					DrawVectorTextBlock(@*Item\Value, ValueX, Y - 2)
					;}
			EndSelect
			
			If *Item\Arrows
				PropertyBox_DrawArrows(*GadgetData, *Item, ValueX + PropertyBox_ItemValueWidth(*GadgetData, *Item), Y)
			EndIf
			
			VectorSourceColor(\ThemeData\TextColor[#Cold])
		EndWith
	EndProcedure
	
	Procedure PropertyBox_CountItem(*this.PB_Gadget)
		Protected *GadgetData.PropertyBoxData = *this\vt
		ProcedureReturn ListSize(*GadgetData\Items())
	EndProcedure
	
	; Column 0 is the label, column 1 the value. Combo's "value" text is its whole newline-delimited option list.
	Procedure.s PropertyBox_GetItemText(*this.PB_Gadget, Position.l, Column.l)
		Protected *GadgetData.PropertyBoxData = *this\vt, Result.s
		
		With *GadgetData
			If Position > -1 And Position < ListSize(\Items())
				SelectElement(\Items(), Position)
				If Column = 0
					Result = \Items()\Text\OriginalText
				ElseIf \Items()\Type = #PropertyBox_Combo
					Result = \Items()\Options
				ElseIf \Items()\Type = #PropertyBox_Font
					Result = \Items()\FontName
				Else
					Result = \Items()\Value\OriginalText
				EndIf
			EndIf
		EndWith
		
		ProcedureReturn Result
	EndProcedure
	
	Procedure PropertyBox_SetItemText(*this.PB_Gadget, Position.l, *Text, Column.l)
		Protected *GadgetData.PropertyBoxData = *this\vt, *Item.PropertyBox_Item
		
		PropertyBox_CommitEdit(*GadgetData)
		
		With *GadgetData
			If Position > -1 And Position < ListSize(\Items())
				SelectElement(\Items(), Position)
				*Item = @\Items()
				
				If Column = 0
					*Item\Text\OriginalText = PeekGadgetText(*Text)
					PrepareVectorTextBlock(@*Item\Text)
				ElseIf *Item\Type = #PropertyBox_Combo
					*Item\Options = PeekGadgetText(*Text)
					If *Item\State > CountString(*Item\Options, #LF$)
						*Item\State = 0
					EndIf
					PropertyBox_PrepareValue(*GadgetData, *Item)
				ElseIf *Item\Type = #PropertyBox_Font
					*Item\FontName = PeekGadgetText(*Text)
					PropertyBox_PrepareValue(*GadgetData, *Item)
				Else
					*Item\Value\OriginalText = PeekGadgetText(*Text)
					PropertyBox_PrepareValue(*GadgetData, *Item)
				EndIf
				
				RedrawObject()
			EndIf
		EndWith
	EndProcedure
	
	; Font rows keep their size and style here, and any row its arrows.
	Procedure PropertyBox_GetItemAttribute(*this.PB_Gadget, Position.l, Attribute.l)
		Protected *GadgetData.PropertyBoxData = *this\vt
		
		With *GadgetData
			If Position > -1 And Position < ListSize(\Items())
				SelectElement(\Items(), Position)
				
				Select Attribute
					Case #Attribute_PropertyBox_FontSize
						ProcedureReturn \Items()\FontSize
					Case #Attribute_PropertyBox_FontStyle
						ProcedureReturn \Items()\FontStyle
					Case #Attribute_PropertyBox_Arrows
						ProcedureReturn \Items()\Arrows
					Case #Attribute_PropertyBox_ArrowsEnabled
						ProcedureReturn \Items()\ArrowsEnabled
				EndSelect
			EndIf
		EndWith
	EndProcedure
	
	Procedure PropertyBox_SetItemAttribute(*this.PB_Gadget, Position.l, Attribute.l, Value.l)
		Protected *GadgetData.PropertyBoxData = *this\vt, *Item.PropertyBox_Item
		
		PropertyBox_CommitEdit(*GadgetData)
		
		With *GadgetData
			If Position > -1 And Position < ListSize(\Items())
				SelectElement(\Items(), Position)
				*Item = @\Items()
				
				Select Attribute
					Case #Attribute_PropertyBox_FontSize
						*Item\FontSize = Value
					Case #Attribute_PropertyBox_FontStyle
						*Item\FontStyle = Value
					Case #Attribute_PropertyBox_Arrows
						*Item\Arrows = Bool(Value)
					Case #Attribute_PropertyBox_ArrowsEnabled
						*Item\ArrowsEnabled = Value & 3
					Default
						ProcedureReturn
				EndSelect
				
				PropertyBox_PrepareValue(*GadgetData, *Item)
				RedrawObject()
			EndIf
		EndWith
	EndProcedure
	
	Procedure PropertyBox_GetItemState(*this.PB_Gadget, Position.l)
		Protected *GadgetData.PropertyBoxData = *this\vt, Result
		
		With *GadgetData
			If Position > -1 And Position < ListSize(\Items())
				SelectElement(\Items(), Position)
				Result = \Items()\State
			EndIf
		EndWith
		
		ProcedureReturn Result
	EndProcedure
	
	Procedure PropertyBox_SetItemState(*this.PB_Gadget, Position.l, State.l)
		Protected *GadgetData.PropertyBoxData = *this\vt, *Item.PropertyBox_Item
		
		PropertyBox_CommitEdit(*GadgetData)
		
		With *GadgetData
			If Position > -1 And Position < ListSize(\Items())
				SelectElement(\Items(), Position)
				*Item = @\Items()
				*Item\State = State
				If *Item\Type = #PropertyBox_Combo
					PropertyBox_PrepareValue(*GadgetData, *Item)
				EndIf
				RedrawObject()
			EndIf
		EndWith
	EndProcedure
	
	Procedure PropertyBox_UpdateScrollBar(*GadgetData.PropertyBoxData)	; #True when the bar appeared or went, which resizes every value cell
		Protected Was
		
		With *GadgetData
			Was = \VisibleScrollBar
			If \InternalHeight > \Height
				\VisibleScrollBar = #True
				ScrollBar_SetAttribute_Meta(\ScrollBar, #ScrollBar_Maximum, \InternalHeight)
			Else
				\VisibleScrollBar = #False
				ScrollBar_SetState_Meta(\ScrollBar, 0)
			EndIf
			
			If \VisibleScrollBar <> Was
				ForEach \Items()
					\Items()\Value\Dirty = #True
				Next
				ProcedureReturn #True
			EndIf
		EndWith
	EndProcedure
	
	Procedure PropertyBox_Resize(*This.PB_Gadget, x.l, y.l, Width.l, Height.l)
		Protected *GadgetData.PropertyBoxData = *this\vt
		
		PropertyBox_CommitEdit(*GadgetData)
		
		*this\VT = *GadgetData\OriginalVT
		ResizeGadget(*GadgetData\Gadget, x, y, Width, Height)
		*this\VT = *GadgetData
		
		With *GadgetData
			\Width = GadgetWidth(\Gadget)
			\Height = GadgetHeight(\Gadget)
			
			\TextBlock\Width = \Width 
			\TextBlock\Height = \Height 
			
			ScrollBar_ResizeMeta(\ScrollBar, \Width - #VerticalList_ToolbarThickness - \Border - 1, \Border + 1, #VerticalList_ToolbarThickness, \Height - \Border * 2 - 2)
			ScrollBar_SetAttribute_Meta(\ScrollBar, #ScrollBar_PageLength, \Height)
			
			PropertyBox_UpdateScrollBar(*GadgetData)
			
			ForEach \Items()
				\Items()\Value\Dirty = #True
			Next
			
			PrepareVectorTextBlock(@*GadgetData\TextBlock)
			RedrawObject()
		EndWith
	EndProcedure
	
	Procedure PropertyBox_Redraw(*GadgetData.PropertyBoxData)
		Protected Y, X, FirstElement, ValueX
		
		With *GadgetData
			If Not \Freeze
				If \Border
					AddPathRoundedBox(\OriginX + 1, \OriginY + 1, \Width - 2, \Height - 2, \ThemeData\CornerRadius, \CornerType)
					VectorSourceColor(*GadgetData\ThemeData\LineColor[#Cold])
					StrokePath(2, #PB_Path_Preserve)
				Else
					AddPathRoundedBox(\OriginX, \OriginY, \Width, \Height, \ThemeData\CornerRadius, \CornerType)
				EndIf
				
				VectorSourceColor(\ThemeData\ShadeColor[#Warm])
				ClipPath(#PB_Path_Preserve)
				FillPath()
				
				If ListSize(\Items())
					X = \OriginX + \Border + \MarginWidth + 3
					Y = *GadgetData\OriginY + \Border
					ValueX = \OriginX + \MarginWidth + \ColumnWidth + #PropertyBox_ValueMargin
					
					If \VisibleScrollBar
						SelectElement(\Items(), Floor(\ScrollBar\State / \ItemHeight))
						Y - (\ScrollBar\State % \ItemHeight)
					Else
						FirstElement(\Items())
					EndIf
					
					VectorSourceColor(\ThemeData\TextColor[#Cold])
					
					Repeat
						If \Items()\Type = #PropertyBox_Title
							DrawVectorTextBlock(@\Items()\Text, X + 3, Y - 1)
						Else
							VectorSourceColor(\ThemeData\ShadeColor[#Cold])
							AddPathBox(X, Y, \Width, \ItemHeight - 1)
							FillPath()
							
							VectorSourceColor(\ThemeData\TextColor[#Cold])
							DrawVectorTextBlock(@\Items()\Text, X + 3, Y - 2)
							
							If \Items()\Value\Dirty
								PropertyBox_PrepareValue(*GadgetData, @\Items())	; on the open canvas context
							EndIf
							PropertyBox_DrawValue(*GadgetData, @\Items(), ValueX, Y)
						EndIf
						
						Y + \ItemHeight
					Until Not NextElement(\Items()) Or Y > \Height
					
					VectorSourceColor(\ThemeData\ShadeColor[#Warm])
					MovePathCursor(\OriginX + \ColumnWidth + \MarginWidth + 0.5, \Border)
					AddPathLine(0, \Height, #PB_Path_Relative)
					StrokePath(1)
					
					If Y < \Height
						VectorSourceColor(\ThemeData\ShadeColor[#Cold])
						AddPathBox(X, Y, \Width, \Height - Y)
						FillPath()
					EndIf
					
					If \Editing
						SaveVectorState()
						\String\Redraw(\String)
						RestoreVectorState()
					EndIf
					
					If \VisibleScrollBar
						\ScrollBar\Redraw(\ScrollBar)
					EndIf
				EndIf
			EndIf
		EndWith
	EndProcedure
	
	Procedure PropertyBox_StartEdit(*GadgetData.PropertyBoxData, ItemRow)
		Protected Event.Event, ScrollOffset
		
		With *GadgetData
			If ItemRow < 0 Or ItemRow >= ListSize(\Items()) : ProcedureReturn : EndIf
			SelectElement(\Items(), ItemRow)
			
			\Editing = #True : SetProp_(GadgetID(\Gadget), "UITK_KeepKeys", 1)
			\EditItem = ItemRow
			\EditNumeric = Bool(\Items()\Type = #PropertyBox_TextNumerical)
			\State = ItemRow
			
			; Prime the shared editor with the current value and drop it onto the row.
			\String\String = \Items()\Value\OriginalText
			String_SetFont_Meta(\String, \TextBlock\FontID)
			String_ProcessString(\String)
			
			ScrollOffset = Bool(\VisibleScrollBar) * \ScrollBar\State
			\String\OriginX = \OriginX + \MarginWidth + \ColumnWidth + #PropertyBox_ValueMargin
			\String\OriginY = \OriginY + \Border + ItemRow * \ItemHeight - ScrollOffset
			\String\Width = PropertyBox_ItemValueWidth(*GadgetData, @\Items())
			
			Event\EventType = #Focus
			\String\EventHandler(\String, Event)
			StringSetSelection_Meta(\String, 0, Len(\String\String))
		EndWith
	EndProcedure
	
	; EventData is the edited row + 1: a click may have moved the state before the event is read
	Procedure PropertyBox_CommitEdit(*GadgetData.PropertyBoxData)
		Protected Event.Event, Changed
		
		With *GadgetData
			If \Editing
				\Editing = #False : RemoveProp_(GadgetID(\Gadget), "UITK_KeepKeys")
				
				SelectElement(\Items(), \EditItem)
				Changed = Bool(\Items()\Value\OriginalText <> \String\String)
				\Items()\Value\OriginalText = \String\String
				PropertyBox_PrepareValue(*GadgetData, @\Items())
				If Changed
					PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_ItemTextChange, \EditItem + 1)
				EndIf
				
				Event\EventType = #LostFocus
				\String\EventHandler(\String, Event)
			EndIf
		EndWith
	EndProcedure
	
	Procedure PropertyBox_CancelEdit(*GadgetData.PropertyBoxData)
		Protected Event.Event
		
		With *GadgetData
			If \Editing
				\Editing = #False : RemoveProp_(GadgetID(\Gadget), "UITK_KeepKeys")
				Event\EventType = #LostFocus
				\String\EventHandler(\String, Event)
			EndIf
		EndWith
	EndProcedure
	
	Procedure PropertyBox_ScrollToRow(*GadgetData.PropertyBoxData, Row)
		Protected Top
		
		With *GadgetData
			If Not \VisibleScrollBar
				ProcedureReturn
			EndIf
			
			Top = Row * \ItemHeight
			If Top < \ScrollBar\State
				ScrollBar_SetState_Meta(\ScrollBar, Top)
			ElseIf Top + \ItemHeight > \ScrollBar\State + \Height
				ScrollBar_SetState_Meta(\ScrollBar, Top + \ItemHeight - \Height)
			EndIf
		EndWith
	EndProcedure
	
	Procedure PropertyBox_GetAttribute(*this.PB_Gadget, Attribute)
		Protected *GadgetData.PropertyBoxData = *this\vt
		
		If Attribute = #Attribute_PropertyBox_EditRow
			If *GadgetData\Editing
				ProcedureReturn *GadgetData\EditItem
			EndIf
			ProcedureReturn -1
		EndIf
		ProcedureReturn Default_GetAttribute(*this, Attribute)
	EndProcedure
	
	Procedure.i PropertyBoxEdit(Gadget, Row)
		Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.PropertyBoxData
		
		If *this = 0
			ProcedureReturn #False
		EndIf
		*GadgetData = *this\vt
		With *GadgetData
			If Row < 0 Or Row >= ListSize(\Items()) Or Not SelectElement(\Items(), Row)
				ProcedureReturn #False
			EndIf
			If \Items()\Type <> #PropertyBox_Text And \Items()\Type <> #PropertyBox_TextNumerical
				ProcedureReturn #False
			EndIf
			PropertyBox_CancelEdit(*GadgetData)
			PropertyBox_ScrollToRow(*GadgetData, Row)
			PropertyBox_StartEdit(*GadgetData, Row)
			RedrawObject()
		EndWith
		ProcedureReturn #True
	EndProcedure
	
	Procedure.i PropertyBoxValuePoint(Gadget, Row, *X.Integer, *Y.Integer)
		Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.PropertyBoxData, Top
		
		If *this = 0
			ProcedureReturn #False
		EndIf
		*GadgetData = *this\vt
		With *GadgetData
			If Row < 0 Or Row >= ListSize(\Items())
				ProcedureReturn #False
			EndIf
			Top = \OriginY + \Border + Row * \ItemHeight - Bool(\VisibleScrollBar) * \ScrollBar\State
			If Top < \OriginY Or Top + \ItemHeight > \OriginY + \Height
				ProcedureReturn #False
			EndIf
			*X\i = \OriginX + \MarginWidth + \ColumnWidth + #PropertyBox_ValueMargin + PropertyBox_ValueWidth(*GadgetData) / 2
			*Y\i = Top + \ItemHeight / 2
		EndWith
		ProcedureReturn #True
	EndProcedure
	
	Procedure.i SetPropertyBoxOptionImage(Gadget, Row, Option, ImageID)
		Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.PropertyBoxData
		
		If *this = 0
			ProcedureReturn #False
		EndIf
		*GadgetData = *this\vt
		With *GadgetData
			If Row < 0 Or Row >= ListSize(\Items()) Or Not SelectElement(\Items(), Row) Or \Items()\Type <> #PropertyBox_Combo Or Option < 0
				ProcedureReturn #False
			EndIf
			If ImageID
				\Items()\OptionImage(Str(Option)) = ImageID
			ElseIf FindMapElement(\Items()\OptionImage(), Str(Option))
				DeleteMapElement(\Items()\OptionImage())
			EndIf
			PropertyBox_PrepareValue(*GadgetData, @\Items())
			RedrawObject()
		EndWith
		ProcedureReturn #True
	EndProcedure
	
	; One pass later than PropertyBoxEditNext, so the queued commit is answered first
	Procedure PropertyBox_EditNextHandler()
		Protected *this.PB_Gadget = IsGadget(EventGadget()), *GadgetData.PropertyBoxData, Row = EventData() - 1
		
		If *this = 0 Or Row < 0
			ProcedureReturn
		EndIf
		*GadgetData = *this\vt
		
		PropertyBox_ScrollToRow(*GadgetData, Row)
		PropertyBox_StartEdit(*GadgetData, Row)
		RedrawObject()
	EndProcedure
	
	; Commit and open the next text row, wrapping. The move waits a pass - see the handler above
	Procedure.i PropertyBoxEditNext(Gadget, Backwards = #False)
		Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.PropertyBoxData
		Protected Row, Total, Direction = 1, Loop
		
		If *this = 0
			ProcedureReturn #False
		EndIf
		*GadgetData = *this\vt
		
		With *GadgetData
			If Not \Editing
				ProcedureReturn #False
			EndIf
			
			Total = ListSize(\Items())
			If Backwards
				Direction = -1
			EndIf
			
			Row = \EditItem
			For Loop = 1 To Total - 1
				Row + Direction
				If Row >= Total
					Row = 0
				ElseIf Row < 0
					Row = Total - 1
				EndIf
				
				If SelectElement(\Items(), Row) And (\Items()\Type = #PropertyBox_Text Or \Items()\Type = #PropertyBox_TextNumerical)
					PropertyBox_CommitEdit(*GadgetData)
					RedrawObject()
					PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_PropertyBoxEditNext, Row + 1)	; +1: EventData 0 means "none"
					ProcedureReturn #True
				EndIf
			Next
		EndWith
		
		ProcedureReturn #False
	EndProcedure
	
	Procedure PropertyBox_ComboPopup_Select()
		Protected Gadget = EventGadget(), *GadgetData.PropertyBoxData = GetProp_(GadgetID(Gadget), "UITK_PropertyData")
		
		With *GadgetData
			If \PopupItem >= 0 And \PopupItem < ListSize(\Items())
				SelectElement(\Items(), \PopupItem)
				\Items()\State = GetGadgetState(\ComboPopupList)
				PropertyBox_PrepareValue(*GadgetData, @\Items())
				\State = \PopupItem
				PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
			EndIf
			HideWindow(\ComboPopupWindow, #True)
			RedrawObject()
		EndWith
	EndProcedure
	
	Procedure PropertyBox_ComboPopup_Deactivate()
		Protected *GadgetData.PropertyBoxData = GetProp_(WindowID(EventWindow()), "UITK_PropertyData")
		If *GadgetData : HideWindow(*GadgetData\ComboPopupWindow, #True) : EndIf
	EndProcedure
	
	Procedure PropertyBox_ColorPopup_Change()
		Protected Gadget = EventGadget(), *GadgetData.PropertyBoxData = GetProp_(GadgetID(Gadget), "UITK_PropertyData")
		
		With *GadgetData
			If \PopupItem >= 0 And \PopupItem < ListSize(\Items())
				SelectElement(\Items(), \PopupItem)
				\Items()\State = GetGadgetState(\ColorPopupPicker)
				\State = \PopupItem
				PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
				RedrawObject()
			EndIf
		EndWith
	EndProcedure
	
	Procedure PropertyBox_ColorPopup_Deactivate()
		Protected *GadgetData.PropertyBoxData = GetProp_(WindowID(EventWindow()), "UITK_PropertyData")
		If *GadgetData : HideWindow(*GadgetData\ColorPopupWindow, #True) : EndIf
	EndProcedure
	
	Procedure PropertyBox_OpenComboPopup(*GadgetData.PropertyBoxData, ItemRow)
		Protected Count, Loop, ScrollOffset, ScreenX, ScreenY, PopupWidth, PopupHeight
		
		With *GadgetData
			SelectElement(\Items(), ItemRow)
			\PopupItem = ItemRow
			
			While CountGadgetItems(\ComboPopupList) > 0
				RemoveGadgetItem(\ComboPopupList, 0)
			Wend
			
			If \Items()\Options = ""
				ProcedureReturn
			EndIf
			
			Count = CountString(\Items()\Options, #LF$) + 1
			For Loop = 1 To Count
				If FindMapElement(\Items()\OptionImage(), Str(Loop - 1))
					AddGadgetItem(\ComboPopupList, -1, StringField(\Items()\Options, Loop, #LF$), \Items()\OptionImage())
				Else
					AddGadgetItem(\ComboPopupList, -1, StringField(\Items()\Options, Loop, #LF$))
				EndIf
			Next
			
			If \Items()\State >= 0 And \Items()\State < Count
				SetGadgetState(\ComboPopupList, \Items()\State)
			EndIf
			
			PopupWidth = PropertyBox_ValueWidth(*GadgetData) + #PropertyBox_ValueMargin * 2
			PopupHeight = Count * 22
			If PopupHeight > 22 * 8 : PopupHeight = 22 * 8 : EndIf
			
			ResizeGadget(\ComboPopupList, 0, 0, PopupWidth - \Border * 2, PopupHeight)
			ResizeWindow(\ComboPopupWindow, #PB_Ignore, #PB_Ignore, PopupWidth, PopupHeight + \Border)
			
			ScrollOffset = Bool(\VisibleScrollBar) * \ScrollBar\State
			ScreenX = GadgetX(\Gadget, #PB_Gadget_ScreenCoordinate) + \MarginWidth + \ColumnWidth + #PropertyBox_ValueMargin
			ScreenY = GadgetY(\Gadget, #PB_Gadget_ScreenCoordinate) + \Border + ItemRow * \ItemHeight - ScrollOffset + \ItemHeight
			SetWindowPosPoints(WindowID(\ComboPopupWindow), 0, ScreenX, ScreenY, 0, 0, #SWP_NOZORDER | #SWP_NOREDRAW | #SWP_NOSIZE)
			HideWindow(\ComboPopupWindow, #False)
			SetActiveGadget(\ComboPopupList)
		EndWith
	EndProcedure
	
	; Font rows hand off to PB's own requester rather than a themed popup: it already covers
	; family, size, style and effects, and the alternative is enumerating fonts by hand. It is
	; modal and OS-drawn, so unlike the Combo and Colour popups there's nothing to position or
	; dismiss - it either returns a font or the user cancelled and nothing changes.
	Procedure PropertyBox_OpenFontRequester(*GadgetData.PropertyBoxData, ItemRow)
		With *GadgetData
			If Not SelectElement(\Items(), ItemRow)
				ProcedureReturn
			EndIf
			
			If FontRequester(\Items()\FontName, \Items()\FontSize, #PB_FontRequester_Effects, 0, \Items()\FontStyle, WindowID(\ParentWindow))
				\Items()\FontName = SelectedFontName()
				\Items()\FontSize = SelectedFontSize()
				\Items()\FontStyle = SelectedFontStyle()
				
				PropertyBox_PrepareValue(*GadgetData, @\Items())
				\State = ItemRow
				PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
				RedrawObject()
			EndIf
		EndWith
	EndProcedure
	
	Procedure PropertyBox_OpenColorPopup(*GadgetData.PropertyBoxData, ItemRow)
		Protected ScrollOffset, ScreenX, ScreenY
		
		With *GadgetData
			SelectElement(\Items(), ItemRow)
			\PopupItem = ItemRow
			SetGadgetState(\ColorPopupPicker, \Items()\State)
			
			ScrollOffset = Bool(\VisibleScrollBar) * \ScrollBar\State
			ScreenX = GadgetX(\Gadget, #PB_Gadget_ScreenCoordinate) + \Width - WindowWidth(\ColorPopupWindow) - \Border
			ScreenY = GadgetY(\Gadget, #PB_Gadget_ScreenCoordinate) + \Border + ItemRow * \ItemHeight - ScrollOffset + \ItemHeight
			SetWindowPosPoints(WindowID(\ColorPopupWindow), 0, ScreenX, ScreenY, 0, 0, #SWP_NOZORDER | #SWP_NOREDRAW | #SWP_NOSIZE)
			HideWindow(\ColorPopupWindow, #False)
			SetActiveGadget(\ColorPopupPicker)
		EndWith
	EndProcedure
	
	Procedure PropertyBox_CreatePopups(*GadgetData.PropertyBoxData, Gadget, Flags)
		Protected SavedList = UseGadgetList(0), ParentWindow = WindowID(CurrentWindow())
		
		With *GadgetData
			; Combo dropdown: a borderless window hosting a compact VerticalList.
			\ComboPopupWindow = OpenWindow(#PB_Any, 0, 0, 100, 22, "", #PB_Window_BorderLess | #PB_Window_Invisible, ParentWindow)
			SetProp_(WindowID(\ComboPopupWindow), "UITK_PropertyData", *GadgetData)
			BindEvent(#PB_Event_DeactivateWindow, @PropertyBox_ComboPopup_Deactivate(), \ComboPopupWindow)
			SetWindowColor(\ComboPopupWindow, RGB(Red(\ThemeData\LineColor[#Warm]), Green(\ThemeData\LineColor[#Warm]), Blue(\ThemeData\LineColor[#Warm])))
			
			\ComboPopupList = VerticalList_Popup(\Border, 0, 100 - \Border * 2, 22)
			SetGadgetAttribute(\ComboPopupList, #Attribute_CornerRadius, 0)
			SetGadgetAttribute(\ComboPopupList, #Attribute_ItemHeight, 22)
			SetProp_(GadgetID(\ComboPopupList), "UITK_PropertyData", *GadgetData)
			BindGadgetEvent(\ComboPopupList, @PropertyBox_ComboPopup_Select(), #PB_EventType_Change)
			SetGadgetColor(\ComboPopupList, #Color_Shade_Cold, \ThemeData\BackColor[#Warm])
			SetGadgetColor(\ComboPopupList, #Color_Shade_Warm, \ThemeData\BackColor[#Hot])
			SetGadgetColor(\ComboPopupList, #Color_Shade_Hot, \ThemeData\BackColor[#Hot])
			SetGadgetColor(\ComboPopupList, #Color_Text_Cold, \ThemeData\TextColor[#Cold])
			SetGadgetColor(\ComboPopupList, #Color_Text_Warm, \ThemeData\TextColor[#Warm])
			SetGadgetColor(\ComboPopupList, #Color_Text_Hot, \ThemeData\TextColor[#Hot])
			
			; Colour picker popup.
			\ColorPopupWindow = OpenWindow(#PB_Any, 0, 0, 200, 250, "", #PB_Window_BorderLess | #PB_Window_Invisible, ParentWindow)
			SetProp_(WindowID(\ColorPopupWindow), "UITK_PropertyData", *GadgetData)
			BindEvent(#PB_Event_DeactivateWindow, @PropertyBox_ColorPopup_Deactivate(), \ColorPopupWindow)
			SetWindowColor(\ColorPopupWindow, RGB(Red(\ThemeData\WindowColor), Green(\ThemeData\WindowColor), Blue(\ThemeData\WindowColor)))
			
			\ColorPopupPicker = ColorPicker(#PB_Any, \Border, \Border, 200 - \Border * 2, 250 - \Border * 2, Flags & (#DarkMode | #LightMode))
			SetGadgetColor(\ColorPopupPicker, #Color_Parent, \ThemeData\WindowColor)
			SetProp_(GadgetID(\ColorPopupPicker), "UITK_PropertyData", *GadgetData)
			BindGadgetEvent(\ColorPopupPicker, @PropertyBox_ColorPopup_Change(), #PB_EventType_Change)
		EndWith
		
		UseGadgetList(SavedList)
	EndProcedure
	
	Procedure PropertyBox_Free(*this.PB_Gadget)
		Protected *GadgetData.PropertyBoxData = *this\vt
		
		With *GadgetData
			UnbindEvent(#PB_Event_DeactivateWindow, @PropertyBox_ComboPopup_Deactivate(), \ComboPopupWindow)
			UnbindEvent(#PB_Event_DeactivateWindow, @PropertyBox_ColorPopup_Deactivate(), \ColorPopupWindow)
			
			If IsWindow(\ComboPopupWindow)
				UnbindGadgetEvent(\ComboPopupList, @PropertyBox_ComboPopup_Select(), #PB_EventType_Change)
				FreeGadget(\ComboPopupList)
				CloseWindowLater(\ComboPopupWindow)
			EndIf
			
			If IsWindow(\ColorPopupWindow)
				UnbindGadgetEvent(\ColorPopupPicker, @PropertyBox_ColorPopup_Change(), #PB_EventType_Change)
				FreeGadget(\ColorPopupPicker)
				CloseWindowLater(\ColorPopupWindow)
			EndIf
			
			InlineEditor_Free(\String)
			If \ScrollBar : FreeStructureX(\ScrollBar) : EndIf
		EndWith
		
		ProcedureReturn Default_FreeGadget(*this)
	EndProcedure
	
	Procedure PropertyBox_EventHandler(*GadgetData.PropertyBoxData, *Event.Event)
		Protected Redraw, ItemRow, ScrollOffset, Cursor = #PB_Cursor_Default, c, Side, *Item.PropertyBox_Item
		
		With *GadgetData
			ScrollOffset = Bool(\VisibleScrollBar) * \ScrollBar\State
			
			Select *Event\EventType
				Case #MouseMove ;{
					If \VisibleScrollBar And (*Event\MouseX >= \ScrollBar\OriginX Or \ScrollBar\Drag = #True)
						Redraw = ScrollBar_EventHandler(\ScrollBar, *Event)
					ElseIf \ScrollBar\MouseState
						\ScrollBar\MouseState = #False
						Redraw = #True
					EndIf
					
					If \Editing
						If *Event\MouseX >= \String\OriginX And *Event\MouseX < \String\OriginX + \String\Width And *Event\MouseY >= \String\OriginY And *Event\MouseY < \String\OriginY + \ItemHeight
							Cursor = #PB_Cursor_IBeam
						EndIf
						If \String\Selecting
							*Event\MouseX - \String\OriginX
							*Event\MouseY - \String\OriginY
							If \String\EventHandler(\String, *Event) : Redraw = #True : EndIf
						EndIf
					EndIf
					
					If Not \ScrollBar\Drag And Not (\Editing And \String\Selecting) And *Event\MouseX >= \OriginX + \MarginWidth + \ColumnWidth
						ItemRow = Floor((*Event\MouseY - \OriginY - \Border + ScrollOffset) / \ItemHeight)
						If ItemRow >= 0 And ItemRow < ListSize(\Items())
							SelectElement(\Items(), ItemRow)
							Side = PropertyBox_ArrowAt(*GadgetData, @\Items(), *Event\MouseX)
							If Side And \Items()\ArrowsEnabled & (1 << Bool(Side > 0))
								*Item = @\Items()
								Cursor = #PB_Cursor_Hand
							Else
								Side = 0
							EndIf
						EndIf
					EndIf
					If *Item <> \ArrowItem Or Side <> \ArrowSide
						\ArrowItem = *Item
						\ArrowSide = Side
						Redraw = #True
					EndIf
					;}
				Case #MouseLeave ;{
					If \ScrollBar\MouseState
						Redraw = ScrollBar_EventHandler(\ScrollBar, *Event)
					EndIf
					If \ArrowItem
						\ArrowItem = #Null
						\ArrowSide = 0
						Redraw = #True
					EndIf
					;}
				Case #LeftButtonDown ;{
					If \ScrollBar\MouseState
						If \Editing
							PropertyBox_CommitEdit(*GadgetData)
							Redraw = #True
						EndIf
						Redraw = ScrollBar_EventHandler(\ScrollBar, *Event) | Redraw
					ElseIf \Editing And *Event\MouseX >= \String\OriginX And *Event\MouseX < \String\OriginX + \String\Width And *Event\MouseY >= \String\OriginY And *Event\MouseY < \String\OriginY + \ItemHeight
						; Click inside the active editor: place the caret / start a selection.
						*Event\MouseX - \String\OriginX
						*Event\MouseY - \String\OriginY
						Redraw = \String\EventHandler(\String, *Event)
					Else
						; Any other click commits an edit in progress first.
						If \Editing
							PropertyBox_CommitEdit(*GadgetData)
							Redraw = #True
						EndIf
						
						If *Event\MouseX >= \OriginX + \MarginWidth + \ColumnWidth
							ItemRow = Floor((*Event\MouseY - \OriginY - \Border + ScrollOffset) / \ItemHeight)
							
							If ItemRow >= 0 And ItemRow < ListSize(\Items())
								SelectElement(\Items(), ItemRow)
								\State = ItemRow
								Side = PropertyBox_ArrowAt(*GadgetData, @\Items(), *Event\MouseX)
								
								If Side
									If \Items()\ArrowsEnabled & (1 << Bool(Side > 0))
										PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_PropertyBoxArrow, Side)
									EndIf
								Else
									Select \Items()\Type
										Case #PropertyBox_CheckBox
											If \Items()\State = #True
												\Items()\State = #False
											Else
												\Items()\State = #True
											EndIf
											PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
											Redraw = #True
										Case #PropertyBox_Text, #PropertyBox_TextNumerical
											PropertyBox_StartEdit(*GadgetData, ItemRow)
											Redraw = #True
										Case #PropertyBox_Combo
											PropertyBox_OpenComboPopup(*GadgetData, ItemRow)
										Case #PropertyBox_Color
											PropertyBox_OpenColorPopup(*GadgetData, ItemRow)
										Case #PropertyBox_Font
											PropertyBox_OpenFontRequester(*GadgetData, ItemRow)
									EndSelect
								EndIf
							EndIf
						EndIf
					EndIf
					;}
				Case #LeftButtonUp ;{
					If \ScrollBar\Drag
						Redraw = ScrollBar_EventHandler(\ScrollBar, *Event)
					ElseIf \Editing And \String\Selecting
						*Event\MouseX - \String\OriginX
						*Event\MouseY - \String\OriginY
						Redraw = \String\EventHandler(\String, *Event)
					EndIf
					;}
				Case #KeyDown ;{
					If \Editing
						Select *Event\Param
							Case #PB_Shortcut_Return
								PropertyBox_CommitEdit(*GadgetData)
								Redraw = #True
							Case #PB_Shortcut_Escape
								PropertyBox_CancelEdit(*GadgetData)
								Redraw = #True
							Default
								Redraw = \String\EventHandler(\String, *Event)
						EndSelect
					EndIf
					;}
				Case #KeyUp ;{
					If \Editing
						Redraw = \String\EventHandler(\String, *Event)
					EndIf
					;}
				Case #Input ;{
					If \Editing
						If \EditNumeric
							c = *Event\Param
							If c = '=' Or Left(\String\String, 1) = "="	; begun with =, so an expression and no longer a number
								Redraw = \String\EventHandler(\String, *Event)
							ElseIf (c >= '0' And c <= '9') Or c = '-' Or c = '.' Or c = ','
								Redraw = \String\EventHandler(\String, *Event)
							EndIf
						Else
							Redraw = \String\EventHandler(\String, *Event)
						EndIf
					EndIf
					;}
				Case #LostFocus ;{
					If \Editing
						PropertyBox_CommitEdit(*GadgetData)
						Redraw = #True
					EndIf
					;}
				Case #MouseWheel ;{
					If \Editing
						PropertyBox_CommitEdit(*GadgetData)
						Redraw = #True
					EndIf
					
					If \VisibleScrollBar
						Redraw = ScrollBar_SetState_Meta(\ScrollBar, \ScrollBar\State - *Event\Param * \ItemHeight * 1.5)
						*Event\EventType = #MouseMove
						Redraw = Bool(Not PropertyBox_EventHandler(*GadgetData, *Event))
					EndIf
					;}
			EndSelect
			
			If Cursor <> \EditCursor
				\EditCursor = Cursor
				\OriginalVT\SetGadgetAttribute(\this, #PB_Canvas_Cursor, Cursor)
			EndIf
			
			If Redraw
				RedrawObject()
			EndIf
		EndWith
	EndProcedure
	
	Procedure PropertyBox_AddItem(*This.PB_Gadget, Position.l, *Text, ImageID, Flags.l)
		Protected *GadgetData.PropertyBoxData = *this\vt, *NewItem.PropertyBox_Item
		With *GadgetData
			If Position < 0 Or Position > ListSize(\Items())
				Position = ListSize(\Items())
			EndIf
			
			PropertyBox_CommitEdit(*GadgetData)
			If Position <= \PopupItem
				HideWindow(\ComboPopupWindow, #True)
				HideWindow(\ColorPopupWindow, #True)
			EndIf
			\State = IndexAfterInsert(\State, Position)
			
			If Position < ListSize(\Items())
				SelectElement(\Items(), Position)
				*NewItem = InsertElement(\Items())
			Else
				LastElement(\Items())
				*NewItem = AddElement(\Items())
			EndIf
			
			*NewItem\Text\OriginalText = PeekGadgetText(*Text)
			*NewItem\Text\Image = ImageID
			*NewItem\Text\LineLimit = 1
			*NewItem\Type = Flags
			*NewItem\ArrowsEnabled = 3
			If *NewItem\Type = #PropertyBox_Font
				*NewItem\FontSize = 9
			EndIf
			If *NewItem\Type = #PropertyBox_Title
				*NewItem\Text\FontID = BoldFont
				*NewItem\Text\FontScale = 11
			Else
				*NewItem\Text\FontID = \TextBlock\FontID
			EndIf
			*NewItem\Text\Width = \ColumnWidth
			*NewItem\Text\Height = \ItemHeight
			*NewItem\Text\VAlign = #VAlignCenter
			
			PrepareVectorTextBlock(@*NewItem\Text)
			\InternalHeight + \ItemHeight
			
			If Not PropertyBox_UpdateScrollBar(*GadgetData)
				PropertyBox_PrepareValue(*GadgetData, *NewItem)
			EndIf
			
			ChangeCurrentElement(\Items(), *NewItem)
			Position = ListIndex(\Items())
			RedrawObject()
		EndWith
		
		ProcedureReturn Position
	EndProcedure
	
	Procedure PropertyBox_RemoveItem(*This.PB_Gadget, Position.l)
		Protected *GadgetData.PropertyBoxData = *this\vt
		
		With *GadgetData
			If Position > -1 And SelectElement(\Items(), Position)
				If \Editing And Position = \EditItem
					PropertyBox_CancelEdit(*GadgetData)
				Else
					PropertyBox_CommitEdit(*GadgetData)
					SelectElement(\Items(), Position)
				EndIf
				If Position <= \PopupItem	; likewise a row AFTER the popup's own: closing it there shuts the picker mid-drag
					HideWindow(\ComboPopupWindow, #True)
					HideWindow(\ColorPopupWindow, #True)
				EndIf
				
				If \ArrowItem = @\Items()
					\ArrowItem = #Null
				EndIf
				DeleteElement(\Items())
				
				\State = IndexAfterRemove(\State, Position)
				
				\InternalHeight - \ItemHeight
				
				PropertyBox_UpdateScrollBar(*GadgetData)
				
				RedrawObject()
				ProcedureReturn #True
			EndIf
		EndWith
	EndProcedure
	
	Procedure PropertyBox_ClearItems(*This.PB_Gadget)
		Protected *GadgetData.PropertyBoxData = *this\vt
		
		With *GadgetData
			PropertyBox_CancelEdit(*GadgetData)
			HideWindow(\ComboPopupWindow, #True)
			HideWindow(\ColorPopupWindow, #True)
			
			ClearList(\Items())
			\ArrowItem = #Null
			\State = -1
			\InternalHeight = 0
			\ScrollBar\State = 0
			\VisibleScrollBar = #False
			
			RedrawObject()
		EndWith
	EndProcedure
	
	Procedure PropertyBox_Meta(*GadgetData.PropertyBoxData, *ThemeData, Gadget, x, y, Width, Height, Flags)
		*GadgetData\ThemeData = *ThemeData
		InitializeObject(PropertyBox)
		
		With *GadgetData
			AllocateStructureX(\ScrollBar, ScrollBarData)
			\ItemHeight = #PropertyBox_ItemHeight
			\ColumnWidth = #PropertyBox_ColumnWidth
			\MarginWidth = #PropertyBox_MarginWidth
			
			ScrollBar_Meta(\ScrollBar, *ThemeData, - 1, Width - #VerticalList_ToolbarThickness - \Border - 1, \Border + 1, #VerticalList_ToolbarThickness, Height - \Border * 2 - 2, 0, \InternalHeight, Height , #Gadget_Vertical)
			
			\VT\AddGadgetItem3 = @PropertyBox_AddItem()
			\VT\RemoveGadgetItem = @PropertyBox_RemoveItem()
			\VT\ClearGadgetItemList = @PropertyBox_ClearItems()
			\VT\ResizeGadget = @PropertyBox_Resize()
			\VT\CountGadgetItems = @PropertyBox_CountItem()
			\VT\GetGadgetItemText = @PropertyBox_GetItemText()
			\VT\SetGadgetItemText = @PropertyBox_SetItemText()
			\VT\GetGadgetItemAttribute2 = @PropertyBox_GetItemAttribute()
			\VT\SetGadgetItemAttribute2 = @PropertyBox_SetItemAttribute()
			\VT\GetGadgetItemState = @PropertyBox_GetItemState()
			\VT\SetGadgetItemState = @PropertyBox_SetItemState()
			\VT\GetGadgetAttribute = @PropertyBox_GetAttribute()
			
			; Enable only the needed events
			\SupportedEvent[#MouseWheel] = #True
			\SupportedEvent[#MouseLeave] = #True
			\SupportedEvent[#MouseMove] = #True
			\SupportedEvent[#LeftButtonDown] = #True
			\SupportedEvent[#LeftButtonUp] = #True
			\SupportedEvent[#LeftDoubleClick] = #True
			
			; Shared inline String editor for Text / TextNumerical value cells. Created as
			; a meta gadget (drawn and driven by us), repositioned onto whichever row is
			; being edited — same approach VerticalList uses for its editable items.
			; String_SupportedEvents() enables the keyboard / focus events on THIS gadget
			; so the parent canvas forwards them to the editor.
			\EditCursor = #PB_Cursor_Default
			\String = InlineEditor_Create(*GadgetData, *ThemeData, \Width, \ItemHeight, #HAlignLeft)
			String_SupportedEvents()
			
			; Shared Combo dropdown / Colour picker popups, and cleanup for all of the above.
			\VT\FreeGadget = @PropertyBox_Free()
			PropertyBox_CreatePopups(*GadgetData, Gadget, Flags)
		EndWith
	EndProcedure
	
	Procedure PropertyBox(Gadget, x, y, Width, Height, Flags = #Default)
		Protected Result, *this.PB_Gadget, *GadgetData.PropertyBoxData, *ThemeData
		
		Result = CanvasGadget(Gadget, x, y, Width, Height, #PB_Canvas_Container | #PB_Canvas_Keyboard)
		
		If Result
			CreateGadgetObject(PropertyBoxData)
			PropertyBox_Meta(*GadgetData, *ThemeData, Gadget, x, y, Width, Height, Flags)
			BindGadgetEvent(Gadget, @PropertyBox_EditNextHandler(), #EventType_PropertyBoxEditNext)
			
			RedrawObject()
		EndIf
		
		CloseGadgetList()
		ProcedureReturn Result
	EndProcedure
	
	;}
	
	;{ Tree
	#Tree_BranchWidth = 18
	#Tree_ItemHeight = 19
	#Tree_BranchHeight = 9.5
	#Tree_Dot = 2
	#Tree_Straight = 1
	#Tree_FoldRadius = 7
	
	Structure Tree_Item
		Text.Text
		Level.b
		Folded.b
		*data
	EndStructure
	
	Structure TreeData Extends GadgetData
		InternalHeight.l
		ItemHeight.l
		BranchWidth.l
		VisibleScrollBar.b
		MaxLevel.b
		DrawLine.l
		
		Editable.l
		Editing.b
		EditCursor.b
		*String.StringData
		
		*ScrollBar.ScrollBarData
		List Items.Tree_Item()
	EndStructure
	
	Declare Tree_EndEdit(*GadgetData.TreeData, Keep)
	
	;- Structure walking
	Procedure.i Tree_Select(*GadgetData.TreeData, Index)
		If Index < 0
			ProcedureReturn #False
		EndIf
		ProcedureReturn SelectElement(*GadgetData\Items(), Index)
	EndProcedure
	
	Procedure Tree_HasChildren(*GadgetData.TreeData, Index)
		Protected Result, Level
		
		With *GadgetData
			PushListPosition(\Items())
			If Tree_Select(*GadgetData, Index)
				Level = \Items()\Level
				Result = Bool(NextElement(\Items()) And \Items()\Level > Level)
			EndIf
			PopListPosition(\Items())
		EndWith
		
		ProcedureReturn Result
	EndProcedure
	
	Procedure Tree_ChildCount(*GadgetData.TreeData, Parent)
		Protected Count, Level
		
		With *GadgetData
			PushListPosition(\Items())
			If Tree_Select(*GadgetData, Parent)
				Level = \Items()\Level
				While NextElement(\Items()) And \Items()\Level > Level
					Count + 1
				Wend
			EndIf
			PopListPosition(\Items())
		EndWith
		
		ProcedureReturn Count
	EndProcedure
	
	Procedure Tree_ParentOf(*GadgetData.TreeData, Index)
		Protected Result = -1, Level
		
		With *GadgetData
			PushListPosition(\Items())
			If Tree_Select(*GadgetData, Index)
				Level = \Items()\Level
				While Level And PreviousElement(\Items())
					If \Items()\Level < Level
						Result = ListIndex(\Items())
						Break
					EndIf
				Wend
			EndIf
			PopListPosition(\Items())
		EndWith
		
		ProcedureReturn Result
	EndProcedure
	
	Procedure Tree_RowCount(*GadgetData.TreeData)
		Protected Count, Hidden = -1
		
		With *GadgetData
			ForEach \Items()
				If Hidden >= 0
					If \Items()\Level > Hidden
						Continue
					EndIf
					Hidden = -1
				EndIf
				
				Count + 1
				If \Items()\Folded
					Hidden = \Items()\Level
				EndIf
			Next
		EndWith
		
		ProcedureReturn Count
	EndProcedure
	
	Procedure Tree_SelectRow(*GadgetData.TreeData, Row, *Hidden.Integer)
		; Cursor onto screen row Row, leaving the watermark where Tree_NextVisible can carry the walk on from
		Protected Count = -1
		
		*Hidden\i = -1
		With *GadgetData
			ForEach \Items()
				If *Hidden\i >= 0
					If \Items()\Level > *Hidden\i
						Continue
					EndIf
					*Hidden\i = -1
				EndIf
				
				Count + 1
				If Count = Row
					ProcedureReturn #True
				EndIf
				If \Items()\Folded
					*Hidden\i = \Items()\Level
				EndIf
			Next
		EndWith
		
		ProcedureReturn #False
	EndProcedure
	
	Procedure Tree_NextVisible(*GadgetData.TreeData, *Hidden.Integer)
		With *GadgetData
			If \Items()\Folded
				*Hidden\i = \Items()\Level
			EndIf
			
			While NextElement(\Items())
				If *Hidden\i >= 0
					If \Items()\Level > *Hidden\i
						Continue
					EndIf
					*Hidden\i = -1
				EndIf
				ProcedureReturn #True
			Wend
		EndWith
		
		ProcedureReturn #False
	EndProcedure
	
	Procedure Tree_RowToIndex(*GadgetData.TreeData, Row)
		Protected Hidden
		
		If Row >= 0 And Tree_SelectRow(*GadgetData, Row, @Hidden)
			ProcedureReturn ListIndex(*GadgetData\Items())
		EndIf
		
		ProcedureReturn -1
	EndProcedure
	
	Procedure Tree_IndexToRow(*GadgetData.TreeData, Index)
		Protected Count = -1, Hidden = -1
		
		With *GadgetData
			ForEach \Items()
				If Hidden >= 0
					If \Items()\Level > Hidden
						If ListIndex(\Items()) = Index
							ProcedureReturn -1
						EndIf
						Continue
					EndIf
					Hidden = -1
				EndIf
				
				Count + 1
				If ListIndex(\Items()) = Index
					ProcedureReturn Count
				EndIf
				If \Items()\Folded
					Hidden = \Items()\Level
				EndIf
			Next
		EndWith
		
		ProcedureReturn -1
	EndProcedure
	
	Procedure Tree_UpdateScrollBar(*GadgetData.TreeData)
		With *GadgetData
			If \Freeze
				ProcedureReturn
			EndIf
			
			\InternalHeight = Tree_RowCount(*GadgetData) * \ItemHeight
			\VisibleScrollBar = Bool(\InternalHeight > \Height)
			ScrollBar_SetAttribute_Meta(\ScrollBar, #ScrollBar_Maximum, \InternalHeight)
			If Not \VisibleScrollBar
				ScrollBar_SetState_Meta(\ScrollBar, 0)
			EndIf
		EndWith
	EndProcedure
	
	Procedure Tree_ScrollOffset(*GadgetData.TreeData)
		If *GadgetData\VisibleScrollBar
			ProcedureReturn *GadgetData\ScrollBar\State
		EndIf
		ProcedureReturn 0
	EndProcedure
	
	Procedure Tree_SetFolded(*GadgetData.TreeData, Index, Folded)
		Folded = Bool(Folded)
		
		With *GadgetData
			If Not Tree_Select(*GadgetData, Index) Or Not Tree_HasChildren(*GadgetData, Index)
				ProcedureReturn #False
			EndIf
			If \Items()\Folded = Folded
				ProcedureReturn #False
			EndIf
			
			Tree_EndEdit(*GadgetData, #True)
			Tree_Select(*GadgetData, Index)
			
			\Items()\Folded = Folded
			Tree_UpdateScrollBar(*GadgetData)
			
			If Folded And \State >= 0 And Tree_IndexToRow(*GadgetData, \State) < 0
				\State = Index
			EndIf
		EndWith
		
		ProcedureReturn #True
	EndProcedure
	
	Procedure Tree_ToggleFold(*GadgetData.TreeData, Index)
		Protected Folded, State = *GadgetData\State
		
		With *GadgetData
			If Not Tree_Select(*GadgetData, Index)
				ProcedureReturn #False
			EndIf
			Folded = 1 - \Items()\Folded
			
			If Not Tree_SetFolded(*GadgetData, Index, Folded)
				ProcedureReturn #False
			EndIf
			
			If \State <> State
				PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
			EndIf
			PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_TreeFold, Index)
		EndWith
		
		ProcedureReturn #True
	EndProcedure
	
	Procedure Tree_FlushLines(DrawLine)
		If DrawLine = #Tree_Dot
			DotPath(1, 3)
		ElseIf DrawLine = #Tree_Straight
			StrokePath(1)
		Else
			ResetPath()
		EndIf
	EndProcedure
	
	Procedure Tree_Redraw(*GadgetData.TreeData)
		Protected Y, X, FirstElement, PreviousLevel, PreviousFold, TrunkTop.d, Row, Hidden, Drawing, Level, HasChildren, Dim LastLevel(*GadgetData\MaxLevel), Height
		
		With *GadgetData
			If \Border
				AddPathRoundedBox(\OriginX + 1, \OriginY + 1, \Width - 2, \Height - 2, \ThemeData\CornerRadius, \CornerType)
				VectorSourceColor(*GadgetData\ThemeData\LineColor[#Cold])
				StrokePath(2, #PB_Path_Preserve)
			Else
				AddPathRoundedBox(\OriginX, \OriginY, \Width, \Height, \ThemeData\CornerRadius, \CornerType)
			EndIf
			
			Height = \Height + \ItemHeight
			
			VectorSourceColor(\ThemeData\ShadeColor[#Cold])
			ClipPath(#PB_Path_Preserve)
			FillPath()
			Tree_UpdateScrollBar(*GadgetData)
			
			If ListSize(\Items())
				X = \OriginX + \Border + \BranchWidth + 1
				Y = *GadgetData\OriginY + \Border - (Tree_ScrollOffset(*GadgetData) % \ItemHeight)
				
				Row = 0
				If \VisibleScrollBar
					Row = Floor(Tree_ScrollOffset(*GadgetData) / \ItemHeight)
				EndIf
				
				If Row
					Drawing = Tree_SelectRow(*GadgetData, Row - 1, @Hidden)
					If Drawing
						PreviousLevel = \Items()\Level
						PreviousFold = Tree_HasChildren(*GadgetData, ListIndex(\Items()))
						Drawing = Tree_NextVisible(*GadgetData, @Hidden)
					EndIf
				Else
					PreviousLevel = 1
					PreviousFold = #False
					LastLevel(0) = #Tree_BranchHeight + Y
					Hidden = -1
					FirstElement(\Items())
					Drawing = #True
				EndIf
				
				VectorSourceColor(\ThemeData\TextColor[#Cold])
				
				While Drawing
					If PreviousLevel = \Items()\Level
						TrunkTop = Y - 10
						If PreviousFold
							TrunkTop = Y - \ItemHeight + #Tree_BranchHeight + #Tree_FoldRadius
						EndIf
						MovePathCursor( X + \Items()\Level * \BranchWidth - #Tree_BranchHeight, TrunkTop)
						AddPathLine(0, Y + #Tree_BranchHeight - TrunkTop, #PB_Path_Relative)
					Else
						If PreviousLevel > \Items()\Level
							MovePathCursor( X + \Items()\Level * \BranchWidth - #Tree_BranchHeight, LastLevel(\Items()\Level))
							AddPathLine(0, Y - LastLevel(\Items()\Level) + #Tree_BranchHeight, #PB_Path_Relative)
						Else
							LastLevel(PreviousLevel) = Y + #Tree_BranchHeight - \ItemHeight + #Tree_FoldRadius
							MovePathCursor( X + \Items()\Level * \BranchWidth - #Tree_BranchHeight, Y)
							AddPathLine(0, #Tree_BranchHeight, #PB_Path_Relative)
						EndIf
					EndIf
					AddPathLine(X + \Items()\Level * \BranchWidth, Y + #Tree_BranchHeight)
					
					PushListPosition(\Items())
					Level = \Items()\Level
					HasChildren = Bool(NextElement(\Items()) And \Items()\Level > Level)
					PopListPosition(\Items())
					TextBlock_Ensure(@\Items()\Text)
					
					If \State = ListIndex(\Items())
						Tree_FlushLines(\DrawLine)
						AddPathBox(X + \Items()\Level * \BranchWidth - 2, Y + 1, \Items()\Text\RequiredWidth + 2, \ItemHeight - 1)
						VectorSourceColor(\ThemeData\ShadeColor[#Hot])
						FillPath()
						VectorSourceColor(\ThemeData\TextColor[#Cold])
						
						DrawVectorTextBlock(@\Items()\Text, X + \Items()\Level * \BranchWidth, Y)
						
						SaveVectorState()
						If \Editing
							String_Redraw(\String)
						EndIf
						RestoreVectorState()
						
					Else
						DrawVectorTextBlock(@\Items()\Text, X + \Items()\Level * \BranchWidth, Y)
					EndIf
					
					If \DropHover = ListIndex(\Items())
						Tree_FlushLines(\DrawLine)
						AddPathBox(X + \Items()\Level * \BranchWidth - 2, Y + 1, \Items()\Text\RequiredWidth + 2, \ItemHeight - 1)
						VectorSourceColor(SetAlpha(\ThemeData\TextColor[#Cold],40))
						FillPath()
						VectorSourceColor(\ThemeData\TextColor[#Cold])
					EndIf
					
					If HasChildren
						Tree_FlushLines(\DrawLine)
						
						AddPathCircle(X + \Items()\Level * \BranchWidth - #Tree_BranchHeight, Y + #Tree_BranchHeight, #Tree_FoldRadius)
						VectorSourceColor(\ThemeData\ShadeColor[#Cold])
						FillPath()
						
						VectorSourceColor(\ThemeData\TextColor[#Cold])
						DrawFold(X + \Items()\Level * \BranchWidth - \BranchWidth, Y + (\ItemHeight - \BranchWidth) / 2, \BranchWidth, \Items()\Folded)
					EndIf
					
					PreviousLevel = \Items()\Level
					PreviousFold = HasChildren
					Y + \ItemHeight
					
					If Y > Height
						Break
					EndIf
					Drawing = Tree_NextVisible(*GadgetData, @Hidden)
				Wend
				
				If \DrawLine
					If Drawing And PreviousLevel
						While Tree_NextVisible(*GadgetData, @Hidden)
							If \Items()\Level < PreviousLevel
								MovePathCursor( X + \Items()\Level * \BranchWidth - #Tree_BranchHeight, LastLevel(\Items()\Level))
								AddPathLine(0, \Height - LastLevel(\Items()\Level) + #Tree_BranchHeight, #PB_Path_Relative)
								If \Items()\Level = 0
									Break
								Else
									PreviousLevel = \Items()\Level
								EndIf
							EndIf
						Wend
					EndIf
					
					Tree_FlushLines(\DrawLine)
				EndIf
				
				If \VisibleScrollBar
					\ScrollBar\Redraw(\ScrollBar)
				EndIf
			EndIf
			
		EndWith
	EndProcedure
	
	Procedure Tree_Resize(*This.PB_Gadget, x.l, y.l, Width.l, Height.l)
		Protected *GadgetData.TreeData = *this\vt, PreviousWidth = *GadgetData\Width
		
		Tree_EndEdit(*GadgetData, #True)
		
		*this\VT = *GadgetData\OriginalVT
		ResizeGadget(*GadgetData\Gadget, x, y, Width, Height)
		*this\VT = *GadgetData
		
		With *GadgetData
			\Width = GadgetWidth(\Gadget)
			\Height = GadgetHeight(\Gadget)
			
			\TextBlock\Width = \Width
			\TextBlock\Height = \Height
			
			If PreviousWidth <> \Width
				ForEach \Items()
					\Items()\Text\Width = \Width - (\Items()\Level + 1) * #Tree_BranchWidth
					\Items()\Text\Dirty = #True
				Next
			EndIf
			
			ScrollBar_ResizeMeta(\ScrollBar, \Width - #VerticalList_ToolbarThickness - \Border - 1, \Border + 1, #VerticalList_ToolbarThickness, \Height - \Border * 2 - 2)
			ScrollBar_SetAttribute_Meta(\ScrollBar, #ScrollBar_PageLength, \Height)
			
			Tree_UpdateScrollBar(*GadgetData)
			
			PrepareVectorTextBlock(@*GadgetData\TextBlock)
			RedrawObject()
		EndWith
	EndProcedure
	
	Procedure Tree_BeginEdit(*GadgetData.TreeData)
		Protected Event.Event, Row
		
		With *GadgetData
			Row = Tree_IndexToRow(*GadgetData, \State)	; -1 both with nothing picked and with the pick folded away, where the box would land on somebody else's row
			
			If Not \Editable Or \Editing Or Row < 0 Or Not Tree_Select(*GadgetData, \State)
				ProcedureReturn #False
			EndIf
			
			\Editing = #True : SetProp_(GadgetID(\Gadget), "UITK_KeepKeys", 1)
			\String\String = \Items()\Text\OriginalText
			String_ProcessString(\String)
			
			TextBlock_Ensure(@\Items()\Text)
			\String\OriginX = \OriginX + \Border + \BranchWidth + 1 + \Items()\Level * \BranchWidth + \Items()\Text\TextX
			\String\OriginY = Row * \ItemHeight - Tree_ScrollOffset(*GadgetData) + \Border + 1
			\String\Width = \Items()\Text\Width - \Items()\Text\TextX - \Border * 2 - 1
			
			Event\EventType = #Focus
			\String\EventHandler(\String, Event)
			StringSetSelection_Meta(\String, 0, Len(\String\String))
		EndWith
		
		ProcedureReturn #True
	EndProcedure
	
	Procedure Tree_EndEdit(*GadgetData.TreeData, Keep)
		Protected Event.Event, Changed
		
		With *GadgetData
			If Not \Editing
				ProcedureReturn #False
			EndIf
			
			\Editing = #False : RemoveProp_(GadgetID(\Gadget), "UITK_KeepKeys")
			
			If \EditCursor
				\EditCursor = #PB_Cursor_Default
				\OriginalVT\SetGadgetAttribute(\this, #PB_Canvas_Cursor, #PB_Cursor_Default)
			EndIf
			
			If Keep And SelectElement(\Items(), \State)
				Changed = Bool(\Items()\Text\OriginalText <> \String\String)
				\Items()\Text\OriginalText = \String\String
				PrepareVectorTextBlock(@\Items()\Text)
				If Changed
					PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_ItemTextChange)
				EndIf
			EndIf
			
			Event\EventType = #LostFocus
			\String\EventHandler(\String, Event)
		EndWith
		
		ProcedureReturn #True
	EndProcedure
	
	Procedure Tree_EventHandler(*GadgetData.TreeData, *Event.Event)
		Protected Redraw, Row, Index, TextX, Cursor = *GadgetData\EditCursor, CursorWas = Cursor
		
		With *GadgetData
			Select *Event\EventType
				Case #MouseMove ;{
					Cursor = #PB_Cursor_Default
					
					If \VisibleScrollBar And (*Event\MouseX >= \ScrollBar\OriginX Or \ScrollBar\Drag = #True)
						Redraw = ScrollBar_EventHandler(\ScrollBar, *Event)
					ElseIf \ScrollBar\MouseState
						\ScrollBar\MouseState = #False
						Redraw = #True
					EndIf
					
					If \Editing
						If \String\Selecting = #True
							*Event\MouseX - \String\OriginX
							*Event\MouseY - \String\OriginY
							Redraw = \String\EventHandler(\String, *Event)
							Cursor = #PB_Cursor_IBeam
						ElseIf *Event\MouseY > \String\OriginY And *Event\MouseY < \String\OriginY + \String\Height
							Cursor = #PB_Cursor_IBeam
						EndIf
					EndIf
					;}
				Case #MouseLeave ;{
					If \ScrollBar\MouseState
						Redraw = ScrollBar_EventHandler(\ScrollBar, *Event)
					EndIf
					;}
				Case #LeftButtonDown ;{
					If Cursor = #PB_Cursor_IBeam
						*Event\MouseX - \String\OriginX
						*Event\MouseY - \String\OriginY
						Redraw = \String\EventHandler(\String, *Event)
					Else
						If \Editing
							Redraw = Tree_EndEdit(*GadgetData, #True)
						EndIf
						
						If \ScrollBar\MouseState
							Redraw + ScrollBar_EventHandler(\ScrollBar, *Event)
						ElseIf Tree_Select(*GadgetData, Tree_RowToIndex(*GadgetData, Floor((*Event\MouseY + Tree_ScrollOffset(*GadgetData)) / \ItemHeight)))
							Index = ListIndex(\Items())
							TextBlock_Ensure(@\Items()\Text)
							TextX = \Border + \BranchWidth * (\Items()\Level + 1)
							
							If *Event\MouseX >= TextX - \BranchWidth And *Event\MouseX < TextX
								Redraw = Tree_ToggleFold(*GadgetData, Index) | Redraw
							ElseIf (*Event\MouseX > TextX) And (*Event\MouseX < TextX + \Items()\Text\RequiredWidth)
								If \State <> Index
									\State = Index
									Redraw = #True
									PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
								EndIf
							EndIf
						EndIf
					EndIf
					;}
				Case #RightButtonDown ;{
					If Cursor = #PB_Cursor_IBeam
						*Event\MouseX - \String\OriginX	; same rewrite, same reason to stop here
						*Event\MouseY - \String\OriginY
						Redraw = \String\EventHandler(\String, *Event)
					Else
						If \Editing
							Redraw = Tree_EndEdit(*GadgetData, #True)
						EndIf
						
						If Not \ScrollBar\MouseState
							If Tree_Select(*GadgetData, Tree_RowToIndex(*GadgetData, Floor((*Event\MouseY + Tree_ScrollOffset(*GadgetData)) / \ItemHeight)))
								Index = ListIndex(\Items())
								TextBlock_Ensure(@\Items()\Text)
								TextX = \Border + \BranchWidth * (\Items()\Level + 1)
								
								If (*Event\MouseX > TextX) And (*Event\MouseX < TextX + \Items()\Text\RequiredWidth)
									If \State <> Index
										\State = Index
										Redraw = #True
										PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
									EndIf
									PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_ItemRightClick)
								EndIf
							EndIf
						EndIf
					EndIf
					;}
				Case #LeftButtonUp ;{
					If \EditCursor = #PB_Cursor_IBeam And \String\Selecting = #True
						Redraw = \String\EventHandler(\String, *Event)
					ElseIf \ScrollBar\Drag 
						Redraw = ScrollBar_EventHandler(\ScrollBar, *Event)
					EndIf
					;}
				Case #MouseWheel ;{
					Redraw = Tree_EndEdit(*GadgetData, #True)
					
					If \VisibleScrollBar
						Redraw = ScrollBar_SetState_Meta(\ScrollBar, \ScrollBar\State - *Event\Param * \ItemHeight * 1.5) | Redraw
						*Event\EventType = #MouseMove
						Redraw = Bool(Not Tree_EventHandler(*GadgetData, *Event)) | Redraw
					EndIf
					;}	
				Case #LeftDoubleClick ;{
					If (Not \ScrollBar\MouseState) And Tree_Select(*GadgetData, Tree_RowToIndex(*GadgetData, Floor((*Event\MouseY + Tree_ScrollOffset(*GadgetData)) / \ItemHeight)))
						Index = ListIndex(\Items())
						TextBlock_Ensure(@\Items()\Text)
						TextX = \Border + \BranchWidth * (\Items()\Level + 1)
						
						If (*Event\MouseX > TextX) And (*Event\MouseX < TextX + \Items()\Text\RequiredWidth)
							If \State <> Index
								\State = Index
								Redraw = #True
							EndIf
							PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_ForcefulChange)	; the first click already selected it: a double-click always reports
						EndIf
					EndIf
					;}
				Case #KeyDown ;{
					Select *Event\Param 
						Case #PB_Shortcut_Up ;{
							Row = Tree_IndexToRow(*GadgetData, \State)
							
							If Row > 0
								Tree_EndEdit(*GadgetData, #True)
								
								\State = Tree_RowToIndex(*GadgetData, Row - 1)
								Redraw = #True
								PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
								
								If Tree_ScrollOffset(*GadgetData) > (Row - 1) * \ItemHeight
									ScrollBar_SetState_Meta(\ScrollBar, (Row - 1) * \ItemHeight)
								EndIf
								
							EndIf
							;}
						Case #PB_Shortcut_Down ;{
							Row = Tree_IndexToRow(*GadgetData, \State)	; -1 with nothing picked, which steps onto the first row
							
							If Row < Tree_RowCount(*GadgetData) - 1
								Tree_EndEdit(*GadgetData, #True)
								
								\State = Tree_RowToIndex(*GadgetData, Row + 1)
								PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
								
								If Tree_ScrollOffset(*GadgetData) + \Height < (Row + 2) * \ItemHeight
									ScrollBar_SetState_Meta(\ScrollBar, (Row + 2) * \ItemHeight - \Height)
								EndIf
								
								Redraw = #True
							EndIf
							;}
						Case #PB_Shortcut_Left ;{
							If \Editing
								Redraw = \String\EventHandler(\String, *Event)
							ElseIf Tree_Select(*GadgetData, \State)
								If Tree_HasChildren(*GadgetData, \State) And Not \Items()\Folded
									Redraw = Tree_ToggleFold(*GadgetData, \State)
								Else
									Index = Tree_ParentOf(*GadgetData, \State)
									If Index > -1
										\State = Index
										Redraw = #True
										PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
									EndIf
								EndIf
							EndIf
							;}
						Case #PB_Shortcut_Right ;{
							If \Editing
								Redraw = \String\EventHandler(\String, *Event)
							ElseIf Tree_Select(*GadgetData, \State) And Tree_HasChildren(*GadgetData, \State)
								If \Items()\Folded
									Redraw = Tree_ToggleFold(*GadgetData, \State)
								Else
									\State + 1
									Redraw = #True
									PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
								EndIf
							EndIf
							;}
						Case #PB_Shortcut_F2 ;{
							Redraw = Tree_BeginEdit(*GadgetData)
							;}
						Case #PB_Shortcut_Return ;{
							Redraw = Tree_EndEdit(*GadgetData, #True)
							;}
						Case #PB_Shortcut_Escape ;{
							Redraw = Tree_EndEdit(*GadgetData, #False)	; keep the old name
																		;}
						Default											;{
							If \Editing
								Redraw = \String\EventHandler(\String, *Event)
							EndIf
							;}
					EndSelect
					;}
				Case #LostFocus ;{
					Redraw = Tree_EndEdit(*GadgetData, #True)
					;}
				Default ;{
					If \Editing
						*Event\MouseX - \String\OriginX
						*Event\MouseY - \String\OriginY
						Redraw = \String\EventHandler(\String, *Event)
					EndIf
					;}
			EndSelect
			
			If Cursor <> \EditCursor And Cursor <> CursorWas
				\EditCursor = Cursor
				\OriginalVT\SetGadgetAttribute(\this, #PB_Canvas_Cursor, Cursor)
			EndIf
			
			If Redraw
				RedrawObject()
			EndIf
		EndWith
	EndProcedure
	
	Procedure Tree_AddItem(*This.PB_Gadget, Position.l, *Text, ImageID, Flags.l)
		Protected *GadgetData.TreeData = *this\vt, *NewItem.Tree_Item
		With *GadgetData
			Tree_EndEdit(*GadgetData, #True)
			
			If Position > -1 And Position < ListSize(\Items())
				SelectElement(\Items(), Position)
				*NewItem = InsertElement(\Items())
			Else
				LastElement(\Items())
				*NewItem = AddElement(\Items())
			EndIf
			
			*NewItem\Text\OriginalText = PeekGadgetText(*Text)
			*NewItem\Text\Image = ImageID
			*NewItem\Text\LineLimit = 1
			
			If PreviousElement(\Items())
				*NewItem\Level = Min(Flags, \Items()\Level + 1)
				\MaxLevel = Max(\MaxLevel, *NewItem\Level + 1)
			Else
				*NewItem\Level = 0
			EndIf
			
			*NewItem\Text\FontID = \TextBlock\FontID
			
			*NewItem\Text\Width = \Width - (*NewItem\Level + 1) * #Tree_BranchWidth
			*NewItem\Text\Height = \ItemHeight
			*NewItem\Text\VAlign = #VAlignCenter
			
			*NewItem\Text\Dirty = #True
			Tree_UpdateScrollBar(*GadgetData)
			
			ChangeCurrentElement(\Items(), *NewItem)
			Position = ListIndex(\Items())
			
			\State = IndexAfterInsert(\State, Position)
			
			RedrawObject()
		EndWith
		
		ProcedureReturn Position
	EndProcedure
	
	Procedure Tree_RemoveItem(*This.PB_Gadget, Position.l)
		Protected *GadgetData.TreeData = *this\vt, Count, Loop
		
		With *GadgetData
			If Position > -1 And Position < ListSize(\Items())
				Count = Tree_ChildCount(*GadgetData, Position) + 1
				Tree_EndEdit(*GadgetData, Bool(\State < Position Or \State >= Position + Count))
				
				For Loop = 1 To Count
					SelectElement(\Items(), Position)
					DeleteElement(\Items())
				Next
				
				\State = IndexAfterRemove(\State, Position, Count)
				
				Tree_UpdateScrollBar(*GadgetData)
				
				RedrawObject()
				
			EndIf
		EndWith
	EndProcedure
	
	Procedure Tree_CountItem(*This.PB_Gadget)
		Protected *GadgetData.TreeData = *this\vt
		
		ProcedureReturn ListSize(*GadgetData\Items())
	EndProcedure
	
	Procedure Tree_ClearItems(*This.PB_Gadget)
		Protected *GadgetData.TreeData = *this\vt
		
		With *GadgetData
			Tree_EndEdit(*GadgetData, #False)
			ClearList(\Items())
			\State = - 1
			\ScrollBar\State = 0
			Tree_UpdateScrollBar(*GadgetData)
			
			RedrawObject()
		EndWith
	EndProcedure
	
	Procedure Tree_DropHandler(*GadgetData.TreeData, State, Format, Action, x, y)
		Protected Hover = -1
		
		With *GadgetData
			Select State
				Case #PB_Drag_Enter, #PB_Drag_Update
					If Tree_Select(*GadgetData, Tree_RowToIndex(*GadgetData, Floor((y + Tree_ScrollOffset(*GadgetData)) / \ItemHeight)))
						TextBlock_Ensure(@\Items()\Text)
						If (x > \Border + \BranchWidth * (\Items()\Level + 1)) And (x < \Border + \BranchWidth * (\Items()\Level + 1) + \Items()\Text\RequiredWidth)
							Hover = ListIndex(\Items())
						EndIf
					EndIf
					
					If Hover <> \DropHover
						\DropHover = Hover
						RedrawObject()
					EndIf
					
					If \DropHover > -1
						ProcedureReturn #True
					EndIf
				Case #PB_Drag_Leave
					If \DropHover > -1
						\DropHover = -1
						RedrawObject()
					EndIf
				Case #PB_Drag_Finish
					If \DropHover > -1
						\DropHover = -1
						RedrawObject()
						ProcedureReturn #True
					EndIf
			EndSelect
		EndWith
	EndProcedure
	
	; Getters
	Procedure Tree_GetItemImage(*this.PB_Gadget, Position)
		Protected *GadgetData.TreeData = *this\vt
		With *GadgetData
			If Position > -1 And Position < ListSize(\Items())
				SelectElement(\Items(), Position)
				
				ProcedureReturn \Items()\Text\Image
			EndIf
		EndWith
	EndProcedure
	
	Procedure Tree_GetItemData(*this.PB_Gadget, Position.l)
		Protected *GadgetData.TreeData = *this\vt, *Result
		
		If Position > -1 And SelectElement(*GadgetData\Items(), Position)
			*Result = *GadgetData\Items()\Data
		EndIf
		
		ProcedureReturn *Result
	EndProcedure
	
	Procedure Tree_GetItemAttribute(*this.PB_Gadget, Position.l, Attribute.l)
		Protected *GadgetData.TreeData = *this\vt, *Result
		
		If Position > -1 And SelectElement(*GadgetData\Items(), Position)
			Select Attribute
				Case #Attribute_Tree_ItemDepth
					ProcedureReturn *GadgetData\Items()\Level
				Case #Attribute_Tree_Folded
					ProcedureReturn *GadgetData\Items()\Folded
				Case #Attribute_Tree_ChildCount
					ProcedureReturn Tree_ChildCount(*GadgetData, Position)
				Case #Attribute_Tree_ScreenRow
					ProcedureReturn Tree_IndexToRow(*GadgetData, Position)
					
			EndSelect
		EndIf
	EndProcedure
	
	Procedure Tree_GetItemState(*this.PB_Gadget, Position.l)
		Protected *GadgetData.TreeData = *this\vt, Result
		
		With *GadgetData
			If Not Tree_Select(*GadgetData, Position)
				ProcedureReturn 0
			EndIf
			
			If \State = Position
				Result | #PB_Tree_Selected
			EndIf
			
			If \Items()\Folded Or Not Tree_HasChildren(*GadgetData, Position)
				Result | #PB_Tree_Collapsed
			Else
				Result | #PB_Tree_Expanded
			EndIf
		EndWith
		
		ProcedureReturn Result
	EndProcedure
	
	
	Procedure.s Tree_GetItemText(*this.PB_Gadget, Position.l)
		Protected *GadgetData.TreeData = *this\vt, *Result
		
		If Position > -1 And SelectElement(*GadgetData\Items(), Position)
			ProcedureReturn *GadgetData\Items()\Text\OriginalText
		EndIf
	EndProcedure
	
	; Setters
	Procedure Tree_SetItemAttribute(*this.PB_Gadget, Position.l, Attribute.l, Value.l)
		Protected *GadgetData.TreeData = *this\vt
		
		Tree_EndEdit(*GadgetData, #True)
		
		With *GadgetData
			If Not Tree_Select(*GadgetData, Position)
				ProcedureReturn
			EndIf
			
			Select Attribute
				Case #Attribute_Tree_Folded
					Tree_SetFolded(*GadgetData, Position, Value)
				Default
					ProcedureReturn
			EndSelect
			
			RedrawObject()
		EndWith
	EndProcedure
	
	Procedure Tree_SetItemState(*this.PB_Gadget, Position.l, State.l)
		Protected *GadgetData.TreeData = *this\vt, Redraw
		
		With *GadgetData
			If Not Tree_Select(*GadgetData, Position)
				ProcedureReturn
			EndIf
			
			If State & #PB_Tree_Selected
				If \State <> Position
					Tree_EndEdit(*GadgetData, #True)
					\State = Position
					Redraw = #True
				EndIf
			ElseIf \State = Position
				Tree_EndEdit(*GadgetData, #True)
				\State = -1
				Redraw = #True
			EndIf
			
			If State & #PB_Tree_Expanded
				Redraw = Tree_SetFolded(*GadgetData, Position, #False) | Redraw
			ElseIf State & #PB_Tree_Collapsed
				Redraw = Tree_SetFolded(*GadgetData, Position, #True) | Redraw
			EndIf
			
			If Redraw
				RedrawObject()
			EndIf
		EndWith
	EndProcedure
	
	
	Procedure Tree_SetState(*this.PB_Gadget, State)
		Protected *GadgetData.TreeData = *this\vt
		
		With *GadgetData
			If State < 0 Or State >= ListSize(\Items())
				State = -1
			EndIf
			
			If State <> \State
				Tree_EndEdit(*GadgetData, #True)
				\State = State
				RedrawObject()
			EndIf
		EndWith
	EndProcedure
	
	Procedure Tree_SetItemData(*this.PB_Gadget, Position.l, *Data)
		Protected *GadgetData.TreeData = *this\vt
		
		If Position > -1 And Position < ListSize(*GadgetData\Items())
			SelectElement(*GadgetData\Items(), Position)
			*GadgetData\Items()\Data = *Data
			
			RedrawObject()
		EndIf
	EndProcedure
	
	Procedure Tree_SetItemText(*this.PB_Gadget, Position.l, *Text)
		Protected *GadgetData.TreeData = *this\vt
		
		Tree_EndEdit(*GadgetData, #True)
		
		If Position > -1 And Position < ListSize(*GadgetData\Items())
			SelectElement(*GadgetData\Items(), Position)
			*GadgetData\Items()\Text\OriginalText = PeekGadgetText(*Text)
			*GadgetData\Items()\Text\Dirty = #True
			
			RedrawObject()
		EndIf
	EndProcedure
	
	Procedure Tree_FreeGadget(*this.PB_Gadget)
		Protected *GadgetData.TreeData = *this\vt
		
		FreeStructureX(*GadgetData\ScrollBar)
		InlineEditor_Free(*GadgetData\String)
		
		ProcedureReturn Default_FreeGadget(*this)
	EndProcedure
	
	Procedure Tree_Meta(*GadgetData.TreeData, *ThemeData.Theme, Gadget, x, y, Width, Height, Flags)
		*GadgetData\ThemeData = *ThemeData
		InitializeObject(Tree)
		
		With *GadgetData
			AllocateStructureX(\ScrollBar, ScrollBarData)
			\ItemHeight = #Tree_ItemHeight
			\BranchWidth= #Tree_BranchWidth
			\MaxLevel = 1
			\State = -1
			\InternalHeight = 5
			
			ScrollBar_Meta(\ScrollBar, *ThemeData, -1, Width - #VerticalList_ToolbarThickness - \Border - 1, \Border + 1, #VerticalList_ToolbarThickness, Height - \Border * 2 - 2, 0, \InternalHeight, Height , #Gadget_Vertical)
			
			If Flags & #Tree_NoLine
				\DrawLine = 0
			ElseIf Flags & #Tree_StraightLine
				\DrawLine = #Tree_Straight
			Else
				\DrawLine = #Tree_Dot
			EndIf
			
			\VT\AddGadgetItem3 = @Tree_AddItem()
			\VT\RemoveGadgetItem = @Tree_RemoveItem()
			\VT\ResizeGadget = @Tree_Resize()
			\VT\CountGadgetItems = @Tree_CountItem()
			\VT\ClearGadgetItemList = @Tree_ClearItems()
			
			\VT\SetGadgetItemData = @Tree_SetItemData()
			\VT\SetGadgetItemText = @Tree_SetItemText()
			\VT\SetGadgetItemAttribute2 = @Tree_SetItemAttribute()
			\VT\SetGadgetItemState = @Tree_SetItemState()
			\VT\SetGadgetState = @Tree_SetState()
			
			\VT\GetGadgetItemData = @Tree_GetItemData()
			\VT\GetGadgetItemAttribute2 = @Tree_GetItemAttribute()
			\VT\GetGadgetItemState = @Tree_GetItemState()
			\VT\GetGadgetItemText = @Tree_GetItemText()
			\VT\GetGadgetItemImage = @Tree_GetItemImage()
			
			\VT\DropHandler = @Tree_DropHandler()
			\VT\FreeGadget = @Tree_FreeGadget()
			
			; Enable only the needed events
			\SupportedEvent[#MouseWheel] = #True
			\SupportedEvent[#MouseLeave] = #True
			\SupportedEvent[#MouseMove] = #True
			\SupportedEvent[#LeftButtonDown] = #True
			\SupportedEvent[#RightButtonDown] = #True
			\SupportedEvent[#LeftButtonUp] = #True
			\SupportedEvent[#LeftDoubleClick] = #True
			\SupportedEvent[#KeyDown] = #True
			
			\Editable = Bool(Flags & #Editable)
			\EditCursor = #PB_Cursor_Default
			If \Editable
				\String = InlineEditor_Create(*GadgetData, *ThemeData, \Width, 20, #HAlignLeft)
				String_SupportedEvents()
				CloseGadgetList()
			EndIf
		EndWith
	EndProcedure
	
	Procedure Tree(Gadget, x, y, Width, Height, Flags = #Default)
		Protected Result, *this.PB_Gadget, *GadgetData.TreeData, *ThemeData
		
		Result = CanvasGadget(Gadget, x, y, Width, Height, #PB_Canvas_Keyboard | (Bool(Flags & #Editable) * #PB_Canvas_Container))
		
		If Result
			CreateGadgetObject(TreeData)
			Tree_Meta(*GadgetData, *ThemeData, Gadget, x, y, Width, Height, Flags)
			
			RedrawObject()
		EndIf
		
		ProcedureReturn Result
	EndProcedure
	;}
	
	;{ Menu
	#MenuMinimumWidth = 140
	#MenuSeparatorHeight = 5
	#MenuMargin = 5
	#MenuItemLeftMargin = 20 + #menuMargin
	#MenuSubMenuArrowWidth = 12		; room kept clear at the right of an entry for its unfold triangle
	#MenuShortcutGap = 24			; smallest air between the longest label and the key column
	
	Declare FlatMenu_HideBranch(Menu)
	
	Procedure FlatMenu_SetItemText(*MenuData.FlatMenu, *Item.MenuItem, Text.s)
		Protected Separator = FindString(Text, #TAB$)
		
		If Separator
			*Item\Text\OriginalText = Left(Text, Separator - 1)
			*Item\Shortcut\OriginalText = Mid(Text, Separator + 1)
		Else
			*Item\Text\OriginalText = Text
			*Item\Shortcut\OriginalText = ""
		EndIf
		
		*Item\Text\VAlign = #VAlignCenter
		*Item\Text\Height = *MenuData\ItemHeight
		*Item\Text\Width = 500
		*Item\Text\FontID = *MenuData\FontID
		PrepareVectorTextBlock(@*Item\Text)
		
		; Measured against a generous box here, then re-measured to the real menu
		; width by the reflow — RequiredWidth is what the width formula needs, and
		; it must be known before the width it will be aligned in exists.
		*Item\Shortcut\VAlign = #VAlignCenter
		*Item\Shortcut\HAlign = #HAlignRight
		*Item\Shortcut\LineLimit = 1
		*Item\Shortcut\Height = *MenuData\ItemHeight
		*Item\Shortcut\Width = 500
		*Item\Shortcut\FontID = *MenuData\FontID
		PrepareVectorTextBlock(@*Item\Shortcut)
	EndProcedure
	
	Procedure.i FlatMenu_ItemWidth(*Item.MenuItem)
		Protected Result = *Item\Text\RequiredWidth + #MenuMargin + #MenuItemLeftMargin
		
		If *Item\Shortcut\OriginalText <> ""
			Result + #MenuShortcutGap + *Item\Shortcut\RequiredWidth
		EndIf
		If *Item\SubMenu
			Result + #MenuSubMenuArrowWidth
		EndIf
		
		ProcedureReturn Result
	EndProcedure
	
	Procedure FlatMenu_ReflowShortcuts(*MenuData.FlatMenu)
		With *MenuData
			BeginMeasuring()
			ForEach \Item()
				If \Item()\Type = #Item And \Item()\Shortcut\OriginalText <> ""
					\Item()\Shortcut\Width = \Width - #MenuMargin * 2 - Bool(\Item()\SubMenu <> 0) * #MenuSubMenuArrowWidth
					PrepareVectorTextBlock(@\Item()\Shortcut)
				EndIf
			Next
			EndMeasuring()
		EndWith
	EndProcedure
	
	Procedure FlatMenu_Redraw(*MenuData.FlatMenu)
		Protected Y = 0, VerticalOffset
		
		With *MenuData
			StartCanvasVectorDrawing(\Canvas)
			AddPathBox(0, 0, \Width, \Height)
			VectorSourceColor(\Theme\ShadeColor[#Cold])
			FillPath()
			VectorSourceColor(\Theme\TextColor[#Warm])
			
			ForEach \Item()
				If \Item()\Type = #Separator
					MovePathCursor(#MenuMargin, Y + #MenuSeparatorHeight * 0.5)
					VectorSourceColor(\Theme\TextColor[#Disabled])
					AddPathLine(\Width - #MenuMargin * 2, 0, #PB_Path_Relative)
					StrokePath(1)
					VectorSourceColor(\Theme\TextColor[#Warm])
					Y + #MenuSeparatorHeight
				Else
					If Not \Item()\Disabled
						; The entry owning the currently unfolded child stays lit while the pointer roams it
						If ListIndex(\Item()) = \State Or (\Item()\SubMenu And \Item()\SubMenu = \OpenSubMenu)
							AddPathBox(0, Y, \Width, \ItemHeight)
							VectorSourceColor(\Theme\ShadeColor[#Warm])
							FillPath()
							VectorSourceColor(\Theme\TextColor[#Hot])
							DrawVectorTextBlock(@\Item()\Text, #MenuMargin, Y)
						Else
							DrawVectorTextBlock(@\Item()\Text, #MenuMargin, Y)
						EndIf
						
						If \Item()\Shortcut\OriginalText <> ""
							VectorSourceColor(\Theme\TextColor[#Cold])
							DrawVectorTextBlock(@\Item()\Shortcut, #MenuMargin, Y)
						EndIf
						VectorSourceColor(\Theme\TextColor[#Warm])
					Else
						VectorSourceColor(\Theme\TextColor[#Disabled])
						DrawVectorTextBlock(@\Item()\Text, #MenuMargin, Y)
						If \Item()\Shortcut\OriginalText <> ""	; greyed out with the label it belongs to
							DrawVectorTextBlock(@\Item()\Shortcut, #MenuMargin, Y)
						EndIf
						VectorSourceColor(\Theme\TextColor[#Warm])
					EndIf
					
					If \Item()\SubMenu	; a small right-pointing triangle marks the entries that unfold
						MovePathCursor(\Width - #MenuMargin - 6, Y + \ItemHeight * 0.5 - 4)
						AddPathLine(5, 4, #PB_Path_Relative)
						AddPathLine(-5, 4, #PB_Path_Relative)
						ClosePath()
						FillPath()
					EndIf
					
					Y + \ItemHeight
				EndIf
			Next
			
			StopVectorDrawing()
		EndWith
	EndProcedure
	
	Procedure FlatMenu_HideBranch(Menu)
		Protected *MenuData.FlatMenu = GetProp_(WindowID(Menu), "UITK_MenuData")
		
		If *MenuData
			With *MenuData
				If \OpenSubMenu
					FlatMenu_HideBranch(\OpenSubMenu)
					\OpenSubMenu = 0
				EndIf
				
				\ParentMenu = 0
				\State = -1
				If FlatMenuPressed = \Window	; nothing of this menu's gesture outlives it
					FlatMenuPressed = 0
				EndIf
				
				CompilerIf #PB_Compiler_OS = #PB_OS_Windows
					ShowWindow_(WindowID(\Window), #SW_HIDE)
				CompilerElse
					HideWindow(\Window, #True)
				CompilerEndIf
				PostEvent(#Event_CloseMenu, \Window, 0, 0, \Window)
			EndWith
		EndIf
	EndProcedure
	
	Procedure FlatMenu_CloseChain(*MenuData.FlatMenu)
		Protected Root = *MenuData\Window
		
		While *MenuData\ParentMenu
			Root = *MenuData\ParentMenu
			*MenuData = GetProp_(WindowID(Root), "UITK_MenuData")
		Wend
		
		FlatMenu_HideBranch(Root)
	EndProcedure
	
	Procedure FlatMenu_ChainContains(*MenuData.FlatMenu, Window)
		Protected Menu
		
		If Window = 0
			ProcedureReturn #False
		EndIf
		
		While *MenuData\ParentMenu
			*MenuData = GetProp_(WindowID(*MenuData\ParentMenu), "UITK_MenuData")
		Wend
		
		Menu = *MenuData\Window
		While Menu
			If Menu = Window
				ProcedureReturn #True
			EndIf
			*MenuData = GetProp_(WindowID(Menu), "UITK_MenuData")
			Menu = *MenuData\OpenSubMenu
		Wend
		
		ProcedureReturn #False
	EndProcedure
	
	Procedure FlatMenu_ChainContainsActive(*MenuData.FlatMenu)
		ProcedureReturn FlatMenu_ChainContains(*MenuData, GetActiveWindow())
	EndProcedure
	
	Procedure FlatMenu_OpenSub(*MenuData.FlatMenu, Item)
		Protected *SubData.FlatMenu, X, Y, Loop
		
		With *MenuData
			If \OpenSubMenu
				FlatMenu_HideBranch(\OpenSubMenu)
				\OpenSubMenu = 0
			EndIf
			
			If Not SelectElement(\Item(), Item) Or IsWindow(\Item()\SubMenu) = 0
				ProcedureReturn
			EndIf
			*SubData = GetProp_(WindowID(\Item()\SubMenu), "UITK_MenuData")
			If *SubData = 0
				ProcedureReturn
			EndIf
			
			For Loop = 0 To Item - 1	; the child sits level with its entry
				SelectElement(\Item(), Loop)
				If \Item()\Type = #Separator
					Y + #MenuSeparatorHeight
				Else
					Y + \ItemHeight
				EndIf
			Next
			
			X = WindowX(\Window) + WindowWidth(\Window) - 2
			ExamineDesktops()	; flip to the left side when the child would leave the screen
			If X + WindowWidth(*SubData\Window) > DesktopPointX(DesktopX(0) + DesktopWidth(0))
				X = WindowX(\Window) - WindowWidth(*SubData\Window) + 2
			EndIf
			
			*SubData\ParentMenu = \Window
			*SubData\OwnerWindow = \OwnerWindow
			*SubData\State = -1
			ResizeWindow(*SubData\Window, X, WindowY(\Window) + Y, #PB_Ignore, #PB_Ignore)
			HideWindow(*SubData\Window, #False, #PB_Window_NoActivate)
			CompilerIf #PB_Compiler_OS = #PB_OS_Windows
				SetWindowPos_(WindowID(*SubData\Window), 0, 0, 0, 0, 0, #SWP_NOMOVE | #SWP_NOSIZE | #SWP_NOACTIVATE)
			CompilerEndIf
			FlatMenu_Redraw(*SubData)
			\OpenSubMenu = *SubData\Window
			
			SelectElement(\Item(), Item)
		EndWith
	EndProcedure
	
	Procedure FlatMenu_WindowEvent()
		PostEvent(#Event_MenuDeactivated, EventWindow(), 0, 0, EventWindow())
	EndProcedure
	
	Procedure FlatMenu_Deactivated()
		Protected *MenuData.FlatMenu = GetProp_(WindowID(EventWindow()), "UITK_MenuData")
		
		If *MenuData = 0
			ProcedureReturn
		EndIf
		
		If IsWindowVisible_(WindowID(*MenuData\Window)) = 0
			ProcedureReturn
		EndIf
		
		If FlatMenu_ChainContainsActive(*MenuData)
			ProcedureReturn
		EndIf
		
		If FlatMenuPressed And FlatMenu_ChainContains(*MenuData, FlatMenuPressed)
			ProcedureReturn
		EndIf
		
		FlatMenu_CloseChain(*MenuData)
	EndProcedure
	
	Procedure FlatMenu_CanvasEvent()
		Protected *MenuData.FlatMenu = GetProp_(GadgetID(EventGadget()), "UITK_MenuData"), Y, MouseY, State = - 1
		
		With *MenuData
			Select EventType()
				Case #PB_EventType_MouseMove ;{
					MouseY = GetGadgetAttribute(\Canvas, #PB_Canvas_MouseY)
					CompilerIf #CanvasMouseInPixels
						MouseY / CanvasScale(\Canvas)
					CompilerEndIf
					
					ForEach \Item()
						If \Item()\Type = #Item
							Y + \ItemHeight
							If MouseY <= Y
								If Not \Item()\Disabled
									State = ListIndex(\Item())
								EndIf
								Break
							EndIf
						Else
							Y + #MenuSeparatorHeight
							If MouseY <= Y
								Break
							EndIf
						EndIf
					Next
					
					If State <> \State
						\State = State
						
						If State > -1
							SelectElement(\Item(), State)
							If \Item()\SubMenu
								If \Item()\SubMenu <> \OpenSubMenu
									FlatMenu_OpenSub(*MenuData, State)
								EndIf
							ElseIf \OpenSubMenu	; hovering a plain entry folds the open child away
								FlatMenu_HideBranch(\OpenSubMenu)
								\OpenSubMenu = 0
							EndIf
						ElseIf \OpenSubMenu
							FlatMenu_HideBranch(\OpenSubMenu)
							\OpenSubMenu = 0
						EndIf
						
						FlatMenu_Redraw(*MenuData)
					EndIf
					;}
				Case #PB_EventType_MouseLeave ;{
											  ; Only the hover highlight resets - leaving towards an unfolded child
											  ; must not close it, so the chain is only ended by clicks.
					If \State <> -1
						\State = -1
						FlatMenu_Redraw(*MenuData)
					EndIf
					;}
				Case #PB_EventType_LeftButtonDown ;{
					FlatMenuPressed = \Window
					;}
				Case #PB_EventType_LeftClick ;{
					FlatMenuPressed = 0
					If \State > -1
						SelectElement(\Item(), \State)
						If \Item()\SubMenu
							If \Item()\SubMenu <> \OpenSubMenu	; the click unfolds rather than picks
								FlatMenu_OpenSub(*MenuData, \State)
								FlatMenu_Redraw(*MenuData)
							EndIf
						Else
							If IsWindow(\OwnerWindow)
								PostEvent(#PB_Event_Menu, \OwnerWindow, \Item()\ID)
							Else
								PostEvent(#PB_Event_Menu, EventWindow(), \Item()\ID)
							EndIf
							FlatMenu_CloseChain(*MenuData)
						EndIf
					EndIf
					;}
				Case #PB_EventType_LostFocus ;{
					If GetGadgetData(\Canvas) And IsGadget(GetGadgetData(\Canvas)) And GetGadgetState(GetGadgetData(\Canvas))	; only a window-bar root menu has a bar button; 0 is not one
						SetGadgetState(GetGadgetData(\Canvas), #False)
					EndIf
					;}
			EndSelect
		EndWith
	EndProcedure
	
	Procedure SetFlatMenuColor(Menu, ColorType, Color)
		Protected *MenuData.FlatMenu = GetProp_(WindowID(Menu), "UITK_MenuData")
		
		With *MenuData
			Select ColorType
				Case #Color_WindowBorder
					\Theme\WindowTitle =  RGB(Red(Color), Green(Color), Blue(Color))
					SetWindowColor(\Window, \Theme\WindowTitle)
					
				Case #Color_Back_Cold
					\Theme\ShadeColor[#Cold] = Color
					
				Case #Color_Back_Warm
					\Theme\ShadeColor[#Warm] = Color
					
				Case #Color_Text_Cold
					\Theme\TextColor[#Warm] = Color
					
				Case #Color_Text_Warm
					\Theme\TextColor[#Hot] = Color
					
				Case #Color_Text_Disabled
					\Theme\TextColor[#Disabled] = Color
			EndSelect
		EndWith
	EndProcedure
	
	Procedure FlatMenu(Flags = #Default)
		Protected Result, *MenuData.FlatMenu, GadgetList = UseGadgetList(0)
		
		CompilerIf #PB_Compiler_OS <> #PB_OS_MacOS
			If Not MenuWindow
				MenuWindow = WindowID(OpenWindow(#PB_Any, 0, 0, 100, 100, "Menu Parent", #PB_Window_Invisible | #PB_Window_SystemMenu))
			EndIf
		CompilerEndIf
		
		AllocateStructureX(*MenuData, FlatMenu)
		
		With *MenuData
			CompilerIf #PB_Compiler_OS = #PB_OS_MacOS		; no owner: a Cocoa child window drags its parent on screen, here the hidden "Menu Parent"
				\Window = OpenWindow(#PB_Any, 0, 0, #MenuMinimumWidth, 0, "", #PB_Window_BorderLess | #PB_Window_Invisible)
				CocoaMessage(0, WindowID(\Window), "setLevel:", 101)		; NSPopUpMenuWindowLevel: above the app's windows
			CompilerElse
				\Window = OpenWindow(#PB_Any, 0, 0, #MenuMinimumWidth, 0, "", #PB_Window_BorderLess | #PB_Window_Invisible, MenuWindow)
			CompilerEndIf
			\Canvas = CanvasGadget(#PB_Any, 1, 1, #MenuMinimumWidth, 0, #PB_Canvas_Keyboard)
			\FontID = DefaultFont
			\Width = #MenuMinimumWidth
			\Height = 0
			\State = -1
			\ItemHeight = 30
			\Border = 2
			
			If Flags & #DarkMode
				CopyStructure(DarkTheme, \Theme, Theme)
			ElseIf Flags & #LightMode
				CopyStructure(LightTheme, \Theme, Theme)
			Else
				CopyStructure(*DefaultTheme, @\Theme, Theme)
			EndIf
			
			SetWindowColor(\Window, RGB(Red(\Theme\WindowTitle), Green(\Theme\WindowTitle), Blue(\Theme\WindowTitle)))
			
			SetProp_(WindowID(\Window), "UITK_MenuData", *MenuData)
			SetProp_(GadgetID(\Canvas), "UITK_MenuData", *MenuData)
			
			BindEvent(#PB_Event_DeactivateWindow, @FlatMenu_WindowEvent(), \Window)
			BindEvent(#Event_MenuDeactivated, @FlatMenu_Deactivated(), \Window)
			BindGadgetEvent(\Canvas, @FlatMenu_CanvasEvent())
			
			UseGadgetList(GadgetList)
		EndWith
		ProcedureReturn *MenuData\Window
	EndProcedure
	
	Procedure FreeFlatMenu(Menu)
		Protected *MenuData.FlatMenu, *OtherData.FlatMenu, Window, Changed, GadgetList, Owner, HadFocus
		NewList Windows()
		
		If Not IsWindow(Menu)
			ProcedureReturn
		EndIf
		
		*MenuData = GetProp_(WindowID(Menu), "UITK_MenuData")
		If *MenuData = 0
			ProcedureReturn
		EndIf
		
		If IsWindowVisible_(WindowID(Menu))
			Owner = *MenuData\OwnerWindow
			HadFocus = FlatMenu_ChainContainsActive(*MenuData)
			FlatMenu_CloseChain(*MenuData)
		EndIf
		If FlatMenuPressed = Menu
			FlatMenuPressed = 0
		EndIf
		
		PB_Object_EnumerateStart(PB_Window_Objects)
		While PB_Object_EnumerateNext(PB_Window_Objects, @Window)
			AddElement(Windows())
			Windows() = Window
		Wend
		
		ForEach Windows()
			*OtherData = GetProp_(WindowID(Windows()), "UITK_MenuData")
			If *OtherData And *OtherData <> *MenuData	; a stale SubMenu would point at whichever window takes this number next
				Changed = #False
				ForEach *OtherData\Item()
					If *OtherData\Item()\SubMenu = Menu
						*OtherData\Item()\SubMenu = 0
						Changed = #True
					EndIf
				Next
				If Changed
					FlatMenu_ReflowShortcuts(*OtherData)
					FlatMenu_Redraw(*OtherData)
				EndIf
			EndIf
		
			CompilerIf #PB_Compiler_OS = #PB_OS_Windows
				Protected *WindowData.ThemedWindow = GetProp_(WindowID(Windows()), "UITK_WindowData")
				If *WindowData
					Changed = #False
					ForEach *WindowData\MenuList()
						If IsGadget(*WindowData\MenuList()) And GetGadgetData(*WindowData\MenuList()) = Menu
							FreeGadget(*WindowData\MenuList())
							DeleteElement(*WindowData\MenuList())
							Changed = #True
						EndIf
					Next
					If Changed
						Window_LayoutTitle(*WindowData, #False)
					EndIf
				EndIf
			CompilerEndIf
		Next
		
		UnbindEvent(#PB_Event_DeactivateWindow, @FlatMenu_WindowEvent(), Menu)
		UnbindEvent(#Event_MenuDeactivated, @FlatMenu_Deactivated(), Menu)
		UnbindGadgetEvent(*MenuData\Canvas, @FlatMenu_CanvasEvent())
		RemoveProp_(GadgetID(*MenuData\Canvas), "UITK_MenuData")
		RemoveProp_(WindowID(Menu), "UITK_MenuData")
		
		GadgetList = UseGadgetList(0)
		CloseWindow(Menu)
		UseGadgetList(GadgetList)
		
		FreeStructureX(*MenuData)
		
		If HadFocus And Owner <> Menu And IsWindow(Owner)	; after CloseWindow, which hands the focus to the hidden menu parent
			SetActiveWindow(Owner)
		EndIf
	EndProcedure
	
	Procedure ShowFlatMenu(FlatMenu, X = -1, Y = -1)
		Protected *MenuData.FlatMenu = GetProp_(WindowID(FlatMenu), "UITK_MenuData")
		
		ExamineDesktops()
		
		If X = -1 And Y = -1
			X = DesktopPointX(DesktopMouseX())
			Y = DesktopPointY(DesktopMouseY())
		EndIf
		
		*MenuData\OwnerWindow = GetActiveWindow()	; before the popup takes the focus
		*MenuData\ParentMenu = 0
		*MenuData\State = -1
		
		FlatMenu_Redraw(*MenuData)
		ResizeWindow(*MenuData\Window, X, Y, #PB_Ignore, #PB_Ignore)
		HideWindow(*MenuData\Window, #False)
		SetActiveGadget(*MenuData\Canvas)
	EndProcedure
	
	Procedure FlatMenu_SelectID(*MenuData.FlatMenu, MenuItem)
		ForEach *MenuData\Item()
			If *MenuData\Item()\Type = #Item And *MenuData\Item()\ID = MenuItem
				ProcedureReturn #True
			EndIf
		Next
	EndProcedure
	
	Procedure AddFlatMenuItem(Menu, MenuItem, Position, Text.s, ImageID = 0, SubMenu = 0)
		Protected *MenuData.FlatMenu = GetProp_(WindowID(Menu), "UITK_MenuData"), TextWidth
		
		With *MenuData
			
			If Position > -1 And Position < ListSize(\Item())
				SelectElement(\Item(), Position)
				InsertElement(\Item())
			Else
				LastElement(\Item())
				AddElement(\Item())
			EndIf
			
			\Item()\Type = #Item
			\Item()\ID = MenuItem
			\Item()\SubMenu = SubMenu
			\Height + \ItemHeight
			FlatMenu_SetItemText(*MenuData, @\Item(), Text)
			\Item()\Text\Image = ImageID
			PrepareVectorTextBlock(@\Item()\Text)	; again, now that it carries an icon
			
			TextWidth = FlatMenu_ItemWidth(@\Item())
			If TextWidth > \Width
				\Width = TextWidth
			EndIf
			
			FlatMenu_ReflowShortcuts(*MenuData)
			ResizeWindow(\Window, #PB_Ignore, #PB_Ignore, \Width + 2, \Height + \Border)
			ResizeGadget(\Canvas, #PB_Ignore, #PB_Ignore, \Width, \Height)
			
			FlatMenu_Redraw(*MenuData)
		EndWith
	EndProcedure
	
	Procedure AddFlatMenuSeparator(Menu, Position)
		Protected *MenuData.FlatMenu = GetProp_(WindowID(Menu), "UITK_MenuData")
		
		With *MenuData
			If Position < 0 Or Position >= ListSize(\Item())
				LastElement(\Item())
				AddElement(\Item())
			Else
				SelectElement(\Item(), Position)
				InsertElement(\Item())
			EndIf
			
			\Item()\Type = #Separator
			
			\Height + #MenuSeparatorHeight
			
			ResizeWindow(\Window, #PB_Ignore, #PB_Ignore, \Width + 2, \Height + \Border)
			ResizeGadget(\Canvas, #PB_Ignore, #PB_Ignore, \Width, \Height)
			
			FlatMenu_Redraw(*MenuData)
			
		EndWith
	EndProcedure
	
	Procedure RemoveFlatMenuItem(Menu, MenuItem)
		Protected *MenuData.FlatMenu = GetProp_(WindowID(Menu), "UITK_MenuData")
		
		With *MenuData
			If Not FlatMenu_SelectID(*MenuData, MenuItem)
				ProcedureReturn
			EndIf
			
			\Height - \ItemHeight
			DeleteElement(\Item())
			
			; The removed entry may have been the widest: recompute from what's left.
			\Width = #MenuMinimumWidth
			ForEach \Item()
				If \Item()\Type = #Item And FlatMenu_ItemWidth(@\Item()) > \Width
					\Width = FlatMenu_ItemWidth(@\Item())
				EndIf
			Next
			FlatMenu_ReflowShortcuts(*MenuData)
			
			\State = -1		; the hover index may point past the shortened list
			ResizeWindow(\Window, #PB_Ignore, #PB_Ignore, \Width + 2, \Height + \Border)
			ResizeGadget(\Canvas, #PB_Ignore, #PB_Ignore, \Width, \Height)
			
			FlatMenu_Redraw(*MenuData)
		EndWith
	EndProcedure
	
	Procedure SetFlatMenuItemText(Menu, MenuItem, Text.s)
		Protected *MenuData.FlatMenu = GetProp_(WindowID(Menu), "UITK_MenuData")
		
		With *MenuData
			If Not FlatMenu_SelectID(*MenuData, MenuItem)
				ProcedureReturn
			EndIf
			
			Protected Icon = \Item()\Text\Image	; SetItemText rebuilds the block from scratch
			FlatMenu_SetItemText(*MenuData, @\Item(), Text)
			\Item()\Text\Image = Icon
			PrepareVectorTextBlock(@\Item()\Text)
			
			If FlatMenu_ItemWidth(@\Item()) > \Width
				\Width = FlatMenu_ItemWidth(@\Item())
				ResizeWindow(\Window, #PB_Ignore, #PB_Ignore, \Width + 2, \Height + \Border)
				ResizeGadget(\Canvas, #PB_Ignore, #PB_Ignore, \Width, \Height)
			EndIf
			FlatMenu_ReflowShortcuts(*MenuData)	; the new keys need aiming even when nothing moved
			
			FlatMenu_Redraw(*MenuData)
		EndWith
	EndProcedure
	
	Procedure DisableFlatMenuItem(Menu, MenuItem, State)
		Protected *MenuData.FlatMenu = GetProp_(WindowID(Menu), "UITK_MenuData")
		
		State = Bool(State)
		If FlatMenu_SelectID(*MenuData, MenuItem) And *MenuData\Item()\Disabled <> State
			*MenuData\Item()\Disabled = State
			FlatMenu_Redraw(*MenuData)
		EndIf
	EndProcedure
	
	Procedure.s FlatMenu_NativeLabel(*Item.MenuItem)
		If *Item\Shortcut\OriginalText <> ""
			ProcedureReturn *Item\Text\OriginalText + #TAB$ + *Item\Shortcut\OriginalText
		EndIf
		ProcedureReturn *Item\Text\OriginalText
	EndProcedure
	
	; Getters
	Procedure.i FlatMenuOpenSub(FlatMenu)
		Protected *MenuData.FlatMenu = GetProp_(WindowID(FlatMenu), "UITK_MenuData")
		
		If *MenuData
			ProcedureReturn *MenuData\OpenSubMenu
		EndIf
		ProcedureReturn 0
	EndProcedure
	
	Procedure.i FlatMenuHoverItem(FlatMenu)
		Protected *MenuData.FlatMenu = GetProp_(WindowID(FlatMenu), "UITK_MenuData")
		
		If *MenuData
			ProcedureReturn *MenuData\State
		EndIf
		ProcedureReturn -1
	EndProcedure
	
	;}
	
	;{ Tab
	
	; The four colors below are OVERRIDES: 0 means "the theme's", and each one names the very theme slot it replaces (see Tab_SetItemColor)
	Structure Tab_Item
		ImageX.l
		ImageY.l
		imageID.i
		Color.i			; #Color_Special3_Warm - the accent strip across the top of the selected item
		Face.i			; #Color_Shade_Hot - the selected item's face
		HoverFace.i		; #Color_Shade_Warm - a hovered item's face
		Ink.i			; #Color_Text_Cold - the label
		Text.Text
	EndStructure
	
	Structure TabData Extends GadgetData
		ItemWidth.l
		HoverItem.l			; hovered item index, -1 when none (the base \MouseState stays a #Cold/#Warm/#Hot state)
		List Items.Tab_Item()
	EndStructure
	
	Procedure Tab_LayoutItem(*GadgetData.TabData, *Item.Tab_Item)
		Protected HBitmap.UITK_BitmapInfo
		
		With *GadgetData
			*Item\Text\Width = \ItemWidth
			*Item\Text\Height = Floor(\Height * 0.95)
			PrepareVectorTextBlock(@*Item\Text)
			
			If *Item\imageID
				UITK_GetImageSize(*Item\imageID, @HBitmap)
				*Item\ImageX = (\ItemWidth - HBitmap\bmWidth) * 0.5
				*Item\ImageY = (\Height - 10 - HBitmap\bmHeight) * 0.5
			EndIf
		EndWith
	EndProcedure
	
	Procedure Tab_ItemRedraw(*Item.Tab_Item, X, Y, Width, Height, State, *Theme.Theme)
		Protected Accent = *Item\Color, Face, Ink = *Item\Ink
		
		If Accent = 0 : Accent = *Theme\Special3[#Warm] : EndIf	; an unset override is 0, which no stored color can be - see Tab_SetItemColor
		If Ink = 0 : Ink = *Theme\TextColor[#Cold] : EndIf
		
		If State = #Hot
			Face = *Item\Face
			If Face = 0 : Face = *Theme\ShadeColor[#Hot] : EndIf
			AddPathRoundedBox(X,Y, Width, 10, 4, #Corner_Top)
			VectorSourceColor(Accent)
			FillPath()
			AddPathBox(X, Y + 5, Width, Height - 5)
			VectorSourceColor(Face)
			FillPath()
			
			Y - 4
		ElseIf State = #Warm
			Face = *Item\HoverFace
			If Face = 0 : Face = *Theme\ShadeColor[#Warm] : EndIf
			AddPathRoundedBox(X, Y + 4, Width, Height - 4, 4, #Corner_Top)
			VectorSourceColor(Face)
			FillPath()
		EndIf
		
		VectorSourceColor(Ink)	; set for EVERY state, not just the two that filled over the caller's source color
		
		If *Item\imageID
			MovePathCursor(X + *Item\ImageX, Y + *Item\ImageY)
			DrawImageInPoints(*Item\imageID)
		EndIf
		
		DrawVectorTextBlock(@*Item\Text, X, Y)
	EndProcedure
	
	Procedure Tab_Redraw(*GadgetData.TabData)
		With *GadgetData
			Protected X = \OriginX + \Border
			
			If ListSize(\Items())
				VectorSourceColor(\ThemeData\TextColor[#Cold])
				
				FirstElement(\Items())
				
				Repeat
					If ListIndex(\Items()) = \State
						Tab_ItemRedraw(@\Items(), X, \OriginY, \ItemWidth, \Height, #Hot, \ThemeData)
					ElseIf ListIndex(\Items()) = \HoverItem
						Tab_ItemRedraw(@\Items(), X, \OriginY, \ItemWidth, \Height, #Warm, \ThemeData)
					Else
						Tab_ItemRedraw(@\Items(), X, \OriginY, \ItemWidth, \Height, #Cold, \ThemeData)
					EndIf
					
					X + \ItemWidth
				Until X > \Width Or Not NextElement(\Items())
			EndIf
			
		EndWith
	EndProcedure
	
	Procedure Tab_Resize(*This.PB_Gadget, x.l, y.l, Width.l, Height.l)
		Protected *GadgetData.TabData = *this\vt, PreviousHeight
		
		*this\VT = *GadgetData\OriginalVT
		ResizeGadget(*GadgetData\Gadget, x, y, Width, Height)
		*this\VT = *GadgetData
		
		With *GadgetData
			PreviousHeight = \Height
			\Width = GadgetWidth(\Gadget)
			\Height = GadgetHeight(\Gadget)
			
			If PreviousHeight <> \Height
				BeginMeasuring()
				ForEach \Items()
					Tab_LayoutItem(*GadgetData, @\Items())
				Next
				EndMeasuring()
			EndIf
			
			RedrawObject()
		EndWith
	EndProcedure
	
	Procedure Tab_EventHandler(*GadgetData.TabData, *Event.Event)
		Protected Redraw, HoverItem
		
		With *GadgetData
			Select *Event\EventType
				Case #MouseMove ;{
					If \ItemWidth > 0
						HoverItem = Floor(*Event\MouseX / \ItemWidth)
					Else
						HoverItem = -1
					EndIf
					If HoverItem <> \HoverItem
						If HoverItem < ListSize(\Items())
							\HoverItem = HoverItem
							Redraw = #True
						Else
							\HoverItem = -1
							Redraw = #True
						EndIf
					EndIf
					;}
				Case #MouseLeave ;{
					If \HoverItem <> -1
						\HoverItem = -1
						Redraw = #True
					EndIf
					;}
				Case #LeftButtonDown ;{
					If \HoverItem > -1 And \HoverItem <> \State
						\State = \HoverItem
						Redraw = #True
						PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
					EndIf
					;}
			EndSelect
			If Redraw
				RedrawObject()
			EndIf
		EndWith
	EndProcedure
	
	Procedure Tab_AddItem(*This.PB_Gadget, Position.l, *Text, ImageID, Flags.l)
		Protected *GadgetData.TabData = *this\vt, *NewItem.Tab_Item
		With *GadgetData
			
			If Position > -1 And Position < ListSize(\Items())
				SelectElement(\Items(), Position)
				*NewItem = InsertElement(\Items())
			Else
				LastElement(\Items())
				*NewItem = AddElement(\Items())
			EndIf
			
			*NewItem\Text\OriginalText = PeekGadgetText(*Text)
			*NewItem\Text\LineLimit = 1
			*NewItem\Text\FontID = \TextBlock\FontID
			*NewItem\Text\VAlign = #VAlignBottom
			*NewItem\Text\HAlign = #HAlignCenter
			*NewItem\imageID = ImageID	; the four color fields stay 0, ie. the theme's - an item added before a SetGadgetColor now follows it
			Tab_LayoutItem(*GadgetData, *NewItem)
			
			ChangeCurrentElement(\Items(), *NewItem)
			Position = ListIndex(\Items())
			If \State = -1	; as PanelGadget: there is always a current tab
				\State = 0
			Else
				\State = IndexAfterInsert(\State, Position)
			EndIf
			\HoverItem = -1
			RedrawObject()
		EndWith
		
		ProcedureReturn Position
	EndProcedure
	
	Procedure Tab_RemoveItem(*This.PB_Gadget, Position.l)
		Protected *GadgetData.TabData = *this\vt
		
		With *GadgetData
			If Position > -1 And Position < ListSize(\Items())
				SelectElement(\Items(), Position)
				DeleteElement(\Items())
				
				
				If \State > Position Or \State = ListSize(\Items())	; as PanelGadget: the next tab becomes current, or the previous one when the last goes
					\State - 1
				EndIf
				\HoverItem = -1
				
				RedrawObject()
			EndIf
		EndWith
	EndProcedure
	
	Procedure Tab_CountItem(*This.PB_Gadget)
		Protected *GadgetData.TabData = *this\vt
		
		ProcedureReturn ListSize(*GadgetData\Items())
	EndProcedure
	
	; Getters
	Procedure.s Tab_GetItemText(*this.PB_Gadget, Position.l)
		Protected *GadgetData.TabData = *this\vt
		With *GadgetData
			If Position > -1 And Position < ListSize(\Items())
				SelectElement(\Items(), Position)
				ProcedureReturn \Items()\Text\OriginalText
			EndIf
		EndWith
	EndProcedure
	
	Procedure Tab_GetItemImage(*this.PB_Gadget, Position)
		Protected *GadgetData.TabData = *this\vt
		With *GadgetData
			If Position > -1 And Position < ListSize(\Items())
				SelectElement(\Items(), Position)
				
				ProcedureReturn \Items()\imageID
			EndIf
		EndWith
	EndProcedure
	
	; The color that will actually be PAINTED, override or theme - asking an item what it looks like should not need a second call to find out whether it was overridden
	Procedure Tab_GetItemColor(*this.PB_Gadget, Position.l, ColorType.l, Column.l)
		Protected *GadgetData.TabData = *this\vt, Result
		
		With *GadgetData
			If Position < 0 Or Position >= ListSize(\Items())
				ProcedureReturn 0
			EndIf
			SelectElement(\Items(), Position)
			Select ColorType
					Case #Color_Special3_Warm : Result = \Items()\Color     : If Result = 0 : Result = \ThemeData\Special3[#Warm]   : EndIf
					Case #Color_Shade_Hot     : Result = \Items()\Face      : If Result = 0 : Result = \ThemeData\ShadeColor[#Hot]  : EndIf
					Case #Color_Shade_Warm    : Result = \Items()\HoverFace : If Result = 0 : Result = \ThemeData\ShadeColor[#Warm] : EndIf
					Case #Color_Text_Cold     : Result = \Items()\Ink       : If Result = 0 : Result = \ThemeData\TextColor[#Cold]  : EndIf
			EndSelect
		EndWith
		
		ProcedureReturn RGB(Red(Result), Green(Result), Blue(Result))	; alpha dropped, as Default_GetColor does
	EndProcedure
	
	
	; Setters
	Procedure Tab_SetItemText(*this.PB_Gadget, Position.l, *Text)
		Protected *GadgetData.TabData = *this\vt
		
		With *GadgetData
			If Position > -1 And Position < ListSize(\Items())
				SelectElement(\Items(), Position)
				\Items()\Text\OriginalText = PeekGadgetText(*Text)
				PrepareVectorTextBlock(@\Items()\Text)
				RedrawObject()
				ProcedureReturn #True
			EndIf
		EndWith
	EndProcedure
	
	; ColorType is the THEME SLOT the item overrides, not a #PB_Gadget_* role - the Tab_Item fields name them
	Procedure Tab_SetItemColor(*this.PB_Gadget, Position.l, ColorType.l, Color, Column.l)
		Protected *GadgetData.TabData = *this\vt
		
		With *GadgetData
			If Position < 0 Or Position >= ListSize(\Items())
				ProcedureReturn
			EndIf
			Color = OpaqueColor(Color)	; as Default_SetColor does, which is what leaves 0 free to mean "unset, use the theme's"
			SelectElement(\Items(), Position)
			Select ColorType
				Case #Color_Special3_Warm : \Items()\Color = Color
				Case #Color_Shade_Hot     : \Items()\Face = Color
				Case #Color_Shade_Warm    : \Items()\HoverFace = Color
				Case #Color_Text_Cold     : \Items()\Ink = Color
				Default                   : ProcedureReturn	; a slot a tab item never paints from - say nothing rather than store a color nobody will read
			EndSelect
			RedrawObject()
		EndWith
	EndProcedure
	
	Procedure Tab_SetState(*this.PB_Gadget, State)
		Protected *GadgetData.TabData = *this\vt
		
		If State > -1 And State < ListSize(*GadgetData\Items())
			*GadgetData\State = State
			RedrawObject()
		EndIf
	EndProcedure
	
	Procedure Tab_SetAttribute(*this.PB_Gadget, Attribute.l, Value)
		Protected *GadgetData.TabData = *this\vt
		
		With *GadgetData
			Select Attribute
				Case #Attribute_ItemWidth ;{
					\ItemWidth = Value
					
					BeginMeasuring()
					ForEach \Items()
						Tab_LayoutItem(*GadgetData, @\Items())
					Next
					EndMeasuring()
					;}
				Default ;{
					Default_SetAttribute(IsGadget(\Gadget), Attribute, Value)
					ProcedureReturn	; already redraws
									;}
			EndSelect
		EndWith
		RedrawObject()
	EndProcedure
	
	Procedure Tab_Meta(*GadgetData.TabData, *ThemeData, Gadget, x, y, Width, Height, Flags)
		*GadgetData\ThemeData = *ThemeData
		InitializeObject(Tab)
		
		With *GadgetData
			\ItemWidth = Height
			\State = -1
			\HoverItem = -1
			
			\VT\AddGadgetItem2 = @Tab_AddItem()
			\VT\RemoveGadgetItem = @Tab_RemoveItem()
			\VT\SetGadgetState = @Tab_SetState()
			\VT\ResizeGadget = @Tab_Resize()
			\VT\SetGadgetAttribute = @Tab_SetAttribute()
			\VT\CountGadgetItems = @Tab_CountItem()
			\VT\GetGadgetItemImage = @Tab_GetItemImage()
			\VT\GetGadgetItemText = @Tab_GetItemText()
			\VT\SetGadgetItemText = @Tab_SetItemText()
			\VT\SetGadgetItemColor2 = @Tab_SetItemColor()
			\VT\GetGadgetItemColor2 = @Tab_GetItemColor()
			
			; Enable only the needed events
			\SupportedEvent[#MouseLeave] = #True
			\SupportedEvent[#MouseMove] = #True
			\SupportedEvent[#LeftButtonDown] = #True
		EndWith
	EndProcedure
	
	Procedure Tab(Gadget, x, y, Width, Height, Flags = #Default)
		Protected Result, *this.PB_Gadget, *GadgetData.TabData, *ThemeData
		
		Result = CanvasGadget(Gadget, x, y, Width, Height, #PB_Canvas_Keyboard)	; a tab bar has no native equivalent (PanelGadget owns pages): custom in AccessibilityMode too
		
		If Result
			CreateGadgetObject(TabData)
			Tab_Meta(*GadgetData, *ThemeData, Gadget, x, y, Width, Height, Flags)
			
			RedrawObject()
		EndIf
		
		ProcedureReturn Result
	EndProcedure
	;}
	
	;{ Color picker
	Enumeration
		#ColorPicker_Drag_None
		#ColorPicker_Drag_Hue
		#ColorPicker_Drag_Brightness
	EndEnumeration
	
	Structure ColorPickerData Extends GadgetData
		WheelImg.i
		WheelRadius.l
		WheelX.l
		WheelY.l
		WheelSize.l
		BarWidth.l
		BarX.l
		BrightnessBarY.l
		Color.l
		Hue.f
		HueX.l
		HueY.l
		Saturation.f
		Brightness.f
		BrightnessX.i
		Drag.i
	EndStructure
	
	#ColorPickerBarHeight = 15
	#ColorPickerVerticalMargin = 20	
	
	Procedure HSBToRGB(Hue.f, Saturation.f, Brightness.f) ; Seems a bit janky. It works for my purpose but I wouldn't trust it beyond that
		Protected Red, Green, Blue
		Protected Max = Round(Brightness * 2.55, #PB_Round_Nearest)
		Protected Min = Round((1 - Saturation * 0.01) * Max, #PB_Round_Nearest)
		
		If Saturation = 0
			ProcedureReturn RGB(Max, Max, Max)
		EndIf
		
		If Hue >= 60 And Hue < 180
			Green = Max
			Hue = (Hue - 120) * (Max - Min) * 0.0166666666
			
			If Hue > 0
				Red = Min
				Blue = hue + Red
			Else
				Blue = Min
				Red = Blue - hue
			EndIf
		ElseIf Hue >= 180 And Hue < 300
			Blue = Max
			Hue = (Hue - 240) * (Max - Min) * 0.0166666666
			
			If Hue > 0
				Green = Min
				Red = hue + Green
			Else
				Red = Min
				Green = Red - hue
			EndIf
		Else
			Red = Max
			If Hue >= 300
				Hue - 360
			EndIf
			
			Hue = Hue * (Max - Min) * 0.0166666666
			If hue > 0
				Blue = Min
				Green = hue + Blue
			Else
				Green = Min
				Blue = Green - hue
			EndIf
		EndIf
		
		ProcedureReturn RGB(Red, Green, Blue)
	EndProcedure
	
	Procedure ColorPicker_DrawWheel(*GadgetData.ColorPickerData)
		Protected LoopX, LoopY, TotalDistance.f, PointDistance.f, Hue.f
		With *GadgetData
			If \WheelImg 
				FreeImage(\WheelImg)
			EndIf
			
			\WheelImg = CreateImage(#PB_Any, \WheelSize, \WheelSize, 24)
			StartDrawing(ImageOutput(\WheelImg))
			TotalDistance = (\WheelRadius + 1) / 100
			For LoopX = - \WheelRadius To \WheelRadius
				For LoopY = - \WheelRadius To \WheelRadius
					PointDistance = Sqr(LoopX * LoopX + LoopY * LoopY)
					If PointDistance <= \WheelRadius + 1
						Hue = Degree(ATan2(LoopX / PointDistance, LoopY / PointDistance))
						If Hue < 0 : Hue + 360 : EndIf
						Plot((LoopX + \WheelRadius), (LoopY + \WheelRadius), HSBToRGB(Hue, PointDistance / TotalDistance, 100))
					EndIf
				Next LoopY	
			Next LoopX
			StopDrawing()
			
			StartVectorDrawing(ImageVectorOutput(\WheelImg))
			AddPathBox(0, 0, \WheelRadius * 2 + 1, \WheelRadius * 2 + 1)
			AddPathCircle(\WheelRadius + 0.5, \WheelRadius + 0.5, \WheelRadius + 0.5)
			
			VectorSourceColor(\ThemeData\WindowColor)
			FillPath()
			StopVectorDrawing()
		EndWith
	EndProcedure
	
	Procedure ColorPicker_Redraw(*GadgetData.ColorPickerData)
		With *GadgetData
			MovePathCursor(\WheelX + \OriginX, \WheelY + \OriginY)
			DrawVectorImage(ImageID(\WheelImg))
			
			AddPathBox(\BarX + \OriginX, \BrightnessBarY + \OriginY, \BarWidth, #ColorPickerBarHeight)
			VectorSourceColor(\ThemeData\Highlight)
			StrokePath(2, #PB_Path_Preserve)
			VectorSourceLinearGradient(\BarX + \OriginX, 0, \BarWidth + \BarX + \OriginX, 0)
			VectorSourceGradientColor(SetAlpha($000000, 255), 0)
			VectorSourceGradientColor(SetAlpha(\Color, 255), 1)
			FillPath()
			
			AddPathCircle(\OriginX + \HueX, \OriginY + \HueY, 5)
			AddPathBox(\OriginX + \BrightnessX, \BrightnessBarY - 5, 10, 10 + #ColorPickerBarHeight)
			VectorSourceColor(SetAlpha($000000, 255))
			StrokePath(2)
			
			AddPathCircle(\OriginX + \HueX, \OriginY + \HueY, 4)
			VectorSourceColor(SetAlpha($FFFFFF, 255))
			StrokePath(2, #PB_Path_Preserve)
			VectorSourceColor(SetAlpha(\Color, 255))
			FillPath()
			
			AddPathBox(\OriginX + \BrightnessX + 1, \BrightnessBarY - 4, 8, 8 + #ColorPickerBarHeight)
			VectorSourceColor(SetAlpha($FFFFFF, 255))
			StrokePath(2, #PB_Path_Preserve)
			VectorSourceColor(SetAlpha(\State, 255))
			FillPath()
		EndWith
	EndProcedure
	
	Procedure ColorPicker_EventHandler(*GadgetData.ColorPickerData, *Event.Event)
		Protected Redraw, Hue.f, Saturation.f, PointDistance.f, Angle.f
		
		With *GadgetData
			Select *Event\EventType
				Case #MouseMove
					Select \Drag
						Case #ColorPicker_Drag_Hue
							PointDistance = MinF(Sqr(Pow(*Event\MouseX - (\WheelX + \WheelRadius), 2) + Pow(*Event\MouseY - (\WheelY + \WheelRadius), 2)), \WheelRadius + 1)
							Angle = ATan2((*Event\MouseX - (\WheelX + \WheelRadius)) / PointDistance, (*Event\MouseY - (\WheelY + \WheelRadius)) / PointDistance)
							Hue = Degree(Angle)
							If Hue < 0 : Hue + 360 : EndIf
							Saturation = PointDistance / (\WheelRadius + 1) * 100
							
							If Hue <> \Hue Or Saturation <> \Saturation
								\Hue = Hue
								\Saturation = Saturation
								\Color = HSBToRGB(\Hue, \Saturation, 100)
								\HueX = \WheelX	+ \WheelRadius + PointDistance * Cos(Angle)
								\HueY = \WheelY	+ \WheelRadius + PointDistance * Sin(Angle)
								\State = HSBToRGB(\Hue, \Saturation, \Brightness)
								Redraw = #True
							EndIf
						Case #ColorPicker_Drag_Brightness
							*Event\MouseX = Clamp(*Event\MouseX, \BarX, \BarX + \BarWidth)
							PointDistance = (*Event\MouseX - \BarX) / \BarWidth * 100
							
							If \Brightness <> PointDistance
								\Brightness = PointDistance
								\BrightnessX = *Event\MouseX - 5
								\State = HSBToRGB(\Hue, \Saturation, \Brightness)
								Redraw = #True
							EndIf
					EndSelect
				Case #LeftButtonDown ;{
					If *Event\MouseY >= \WheelY
						If *Event\MouseY <= \WheelY + \WheelSize
							If Sqr(Pow(*Event\MouseX - (\WheelX + \WheelRadius), 2) + Pow(*Event\MouseY - (\WheelY + \WheelRadius), 2)) <= \WheelRadius
								\Drag = #ColorPicker_Drag_Hue
							EndIf
						ElseIf *Event\MouseY >= \BrightnessBarY
							If *Event\MouseY <=  \BrightnessBarY + #ColorPickerBarHeight
								\Drag = #ColorPicker_Drag_Brightness
							EndIf
						EndIf
					EndIf
					
					If \Drag
						*Event\EventType = #MouseMove
						ColorPicker_EventHandler(*GadgetData, *Event)
					EndIf
					;}
				Case #LeftButtonUp ;{
					\Drag = #ColorPicker_Drag_None
					
					;}
			EndSelect
			If Redraw
				RedrawObject()
				PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
			EndIf
		EndWith
	EndProcedure
	
	Procedure ColorPicker_PlaceMarkers(*GadgetData.ColorPickerData)
		With *GadgetData
			\HueX = \WheelX + \WheelRadius + Round((\Saturation * \WheelRadius) * 0.01 * Cos(Radian(\Hue)), #PB_Round_Nearest)
			\HueY = \WheelY + \WheelRadius + Round((\Saturation * \WheelRadius) * 0.01 * Sin(Radian(\Hue)), #PB_Round_Nearest)
			\BrightnessX = \BarX + Round(\Brightness * 0.01 * \BarWidth, #PB_Round_Nearest)
		EndWith
	EndProcedure
	
	Procedure ColorPicker_Layout(*GadgetData.ColorPickerData)
		With *GadgetData
			\WheelSize = Min(\Width, \Height) - 12
			If Not \WheelSize % 2
				\WheelSize - 1
			EndIf
			If \WheelSize < 1
				\WheelSize = 1
			EndIf
			
			\WheelX = (\Width - \WheelSize) * 0.5
			\WheelY = 7
			\BarX = \WheelSize * 0.05
			\BarWidth = \WheelSize - \BarX * 2
			\BarX + \WheelX
			\BrightnessBarY = \WheelSize + \WheelY + #ColorPickerVerticalMargin
			\WheelRadius = Round(\WheelSize * 0.5, #PB_Round_Down)
			
			ColorPicker_PlaceMarkers(*GadgetData)
			ColorPicker_DrawWheel(*GadgetData)
		EndWith
	EndProcedure
	
	Procedure ColorPicker_Resize(*this.PB_Gadget, x.l, y.l, Width.l, Height.l)
		Protected *GadgetData.ColorPickerData = *this\vt
		
		*this\VT = *GadgetData\OriginalVT
		ResizeGadget(*GadgetData\Gadget, x, y, Width, Height)
		*this\VT = *GadgetData
		
		*GadgetData\Width = GadgetWidth(*GadgetData\Gadget)
		*GadgetData\Height = GadgetHeight(*GadgetData\Gadget)
		ColorPicker_Layout(*GadgetData)
		RedrawObject()
	EndProcedure
	
	Procedure ColorPicker_SetState(*This.PB_Gadget, State)
		Protected *GadgetData.ColorPickerData = *this\vt
		Protected.f Red, Green, Blue, Max, Min, Delta
		
		With *GadgetData
			\State = State
			Red = Red(State) / 255
			Green = Green(State) / 255
			Blue = Blue(State) / 255
			
			Max = MaxF(MaxF(Red, Green),Blue)
			Min = MinF(MinF(Red, Green),Blue)
			
			\Brightness = Max * 100
			Delta = Max - Min
			
			If Delta < 0.00001 Or Max = 0
				\Saturation = 0
				\Hue = 0
			Else
				\Saturation = Delta / Max * 100
				
				If Red = max
					\Hue = (Green - Blue) / Delta * 60
				ElseIf Green = max
					\Hue = (((Blue - Red) * 60) / Delta) + 120
				Else
					\Hue = (((Red - Green) * 60) / Delta) + 240
				EndIf
				
				If \Hue < 0
					\Hue + 360
				ElseIf \Hue > 360
					\Hue - 360
				EndIf
			EndIf
			
			\Color = HSBToRGB(\Hue, \Saturation, 100)
			ColorPicker_PlaceMarkers(*GadgetData)
			RedrawObject()
		EndWith
	EndProcedure
	
	Procedure ColorPicker_SetColor(*This.PB_Gadget, ColorType.l, Color)
		Protected *GadgetData.ColorPickerData = *this\vt
		
		If ColorType = #Color_Parent
			*GadgetData\ThemeData\WindowColor = Color
			ColorPicker_DrawWheel(*GadgetData)
		EndIf
		
		Default_SetColor(*This, ColorType, Color)
	EndProcedure
	
	Procedure ColorPicker_Free(*this.PB_Gadget)
		Protected *GadgetData.ColorPickerData = *this\vt
		
		If IsImage(*GadgetData\WheelImg)
			FreeImage(*GadgetData\WheelImg)
		EndIf
		
		ProcedureReturn Default_FreeGadget(*this)
	EndProcedure
	
	Procedure ColorPicker_Meta(*GadgetData.ColorPickerData, *ThemeData, Gadget, x, y, Width, Height, Flags)
		*GadgetData\ThemeData = *ThemeData
		InitializeObject(ColorPicker)
		
		With *GadgetData
			\Color = $FFFFFF
			\State = $FFFFFF
			\Hue = 0
			\Saturation = 0
			\Brightness = 100
			ColorPicker_Layout(*GadgetData)
			
			\SupportedEvent[#MouseMove] = #True
			\SupportedEvent[#LeftButtonDown] = #True
			\SupportedEvent[#LeftButtonUp] = #True
			
			\VT\SetGadgetState = @ColorPicker_SetState()
			\VT\ResizeGadget = @ColorPicker_Resize()
			\VT\SetGadgetColor = @ColorPicker_SetColor()
			\VT\FreeGadget = @ColorPicker_Free()
			
		EndWith
	EndProcedure
	
	Procedure ColorPicker(Gadget, x, y, Width, Height, Flags = #Default)
		Protected Result, *this.PB_Gadget, *GadgetData.ColorPickerData, *ThemeData
		
		Result = CanvasGadget(Gadget, x, y, Width, Height, #PB_Canvas_Keyboard)	; no native equivalent: custom in AccessibilityMode too
		
		If Result
			CreateGadgetObject(ColorPickerData)
			ColorPicker_Meta(*GadgetData, *ThemeData, Gadget, x, y, Width, Height, Flags)
			
			RedrawObject()
		EndIf
		
		ProcedureReturn Result
	EndProcedure
	
	;}
	
	;{ ToolBar
	#ToolBar_SeparatorSize = 9			; span, along the bar's axis, taken by a separator
	#ToolBar_Margin = 3					; inset of a button's box within its square cell
	#ToolBar_TipDelay = 600				; ms of steady hover before an item's tooltip shows
	#ToolBar_ModeChevron_Size = 8		; extra span, along the bar's axis, taken by a mode button's chevron
	#ToolBar_ModeMenuWidth = 140		; minimum width of a mode button's dropdown menu
	#ToolBar_ModeMenuMaxItem = 7		; the dropdown stops growing past this many modes and scrolls instead
	
	Structure ToolBar_Item
		Type.l							; #Toolbar_DefaultButton, #ToolBar_Separator or #ToolBar_ModeButton
		Text.s							; hover-tip text
		*Button.ButtonData				; the button, embedded as a Button_Meta (0 for separators; the icon side of a mode button)
										; Mode button only
		*ModeButton.ButtonData			; the chevron side, opens the mode menu
		ModeChevronIMG.i				; the little triangle drawn on the chevron side
		Mode.l							; active mode index (-1 until a mode is added)
		ModeCount.l
		ModeWindow.i					; borderless popup window hosting the mode menu
		ModeList.i						; VerticalList inside ModeWindow listing the modes
	EndStructure
	
	Structure ToolBarData Extends GadgetData
		Vertical.b
		ButtonSize.l					; square cell size = the bar's cross-axis thickness
		MouseItem.l						; hovered item, or -1
		MouseChevron.b					; the hover is on the chevron side of a mode button
		PressedItem.l					; item with the mouse held on it, or -1
		TipTimer.i						; pending hover-delay timer; 0 = none
		TipItem.l						; the item the timer was armed for
		*ButtonTheme.Theme				; shared palette for the button metas: transparent when cold, ShadeColor on hover/press
		*ModeOpenItem.ToolBar_Item		; item whose mode menu is showing (cleared shortly after the menu closes, like the Combo's Unfolded flag)
		List Items.ToolBar_Item()
	EndStructure
	
	Procedure ToolBar_Forward(*Button.ButtonData, EventType)
		Protected Event.Event
		Event\EventType = EventType
		ProcedureReturn *Button\EventHandler(*Button, @Event)
	EndProcedure
	
	Procedure ToolBar_ItemAt(*GadgetData.ToolBarData, P)
		Protected Offset = *GadgetData\Border, Size
		
		With *GadgetData
			ForEach \Items()
				Select \Items()\Type
					Case #ToolBar_Separator
						Size = #ToolBar_SeparatorSize
					Case #ToolBar_ModeButton
						Size = \ButtonSize + #ToolBar_ModeChevron_Size
					Default
						Size = \ButtonSize
				EndSelect
				
				If P >= Offset And P < Offset + Size
					If \Items()\Type = #ToolBar_Separator
						ProcedureReturn -1
					Else
						ProcedureReturn ListIndex(\Items())
					EndIf
				EndIf
				Offset + Size
			Next
		EndWith
		
		ProcedureReturn -1
	EndProcedure
	
	Procedure ToolBar_Redraw(*GadgetData.ToolBarData)
		Protected Offset, CellX, CellY, *Button.ButtonData
		
		With *GadgetData
			If \Border
				AddPathRoundedBox(\OriginX + 1, \OriginY + 1, \Width - 2, \Height - 2, \ThemeData\CornerRadius, \CornerType)
				VectorSourceColor(\ThemeData\LineColor[#Cold])
				StrokePath(2, #PB_Path_Preserve)
				VectorSourceColor(\ThemeData\BackColor[#Cold])
				FillPath()
			EndIf
			
			Offset = \Border
			
			ForEach \Items()
				If \Vertical
					CellX = \OriginX + \Border
					CellY = \OriginY + Offset
				Else
					CellX = \OriginX + Offset
					CellY = \OriginY + \Border
				EndIf
				
				
				Select \Items()\Type
					Case #ToolBar_Separator ;{
						If \Vertical
							MovePathCursor(CellX + #ToolBar_Margin * 2, CellY + #ToolBar_SeparatorSize * 0.5)
							AddPathLine(\ButtonSize - #ToolBar_Margin * 4, 0, #PB_Path_Relative)
						Else
							MovePathCursor(CellX + #ToolBar_SeparatorSize * 0.5, CellY + #ToolBar_Margin * 2)
							AddPathLine(0, \ButtonSize - #ToolBar_Margin * 4, #PB_Path_Relative)
						EndIf
						VectorSourceColor(\ThemeData\LineColor[#Cold])
						StrokePath(1)
						Offset + #ToolBar_SeparatorSize
						;}
					Case #ToolBar_ModeButton ;{ Mode button: icon side then chevron side, adjacent like a split button
						*Button = \Items()\Button
						*Button\OriginX = CellX + #ToolBar_Margin
						*Button\OriginY = CellY + #ToolBar_Margin
						SaveVectorState()
						*Button\Redraw(*Button)
						RestoreVectorState()
						
						*Button = \Items()\ModeButton
						*Button\OriginX = CellX + #ToolBar_Margin
						*Button\OriginY = CellY + #ToolBar_Margin
						If \Vertical
							*Button\OriginY + \ButtonSize - #ToolBar_Margin * 2 + 1
						Else
							*Button\OriginX + \ButtonSize - #ToolBar_Margin * 2 + 1
						EndIf
						
						SaveVectorState()
						*Button\Redraw(*Button)
						RestoreVectorState()
						Offset + \ButtonSize + #ToolBar_ModeChevron_Size
						;}
					Default ;{ Button
						*Button = \Items()\Button
						*Button\OriginX = CellX + #ToolBar_Margin
						*Button\OriginY = CellY + #ToolBar_Margin
						SaveVectorState()			; Button_Redraw clips to its box; isolate so it doesn't shrink the shared clip
						*Button\Redraw(*Button)
						RestoreVectorState()
						Offset + \ButtonSize
						;}
				EndSelect
				
			Next
		EndWith
	EndProcedure
	
	Procedure ToolBar_ItemOffset(*GadgetData.ToolBarData, Index)
		Protected Offset = *GadgetData\Border
		With *GadgetData
			ForEach \Items()
				If ListIndex(\Items()) = Index
					Break
				EndIf
				Select \Items()\Type
					Case #ToolBar_Separator
						Offset + #ToolBar_SeparatorSize
					Case #ToolBar_ModeButton
						Offset + \ButtonSize + #ToolBar_ModeChevron_Size
					Default
						Offset + \ButtonSize
				EndSelect
			Next
		EndWith
		ProcedureReturn Offset
	EndProcedure
	
	Procedure ToolBar_TipShow(*GadgetData.ToolBarData, Timer)
		Protected X, Y
		
		RemoveGadgetTimer(Timer)
		With *GadgetData
			\TipTimer = 0
			If \MouseItem = \TipItem And \TipItem > -1 And SelectElement(\Items(), \TipItem) And \Items()\Text <> ""
				X = GadgetX(\Gadget, #PB_Gadget_ScreenCoordinate)
				Y = GadgetY(\Gadget, #PB_Gadget_ScreenCoordinate)
				If \Vertical
					X + \Width + 4
					Y + ToolBar_ItemOffset(*GadgetData, \TipItem)
				Else
					X + ToolBar_ItemOffset(*GadgetData, \TipItem)
					Y + \Height + 4
				EndIf
				ShowTooltip(\Items()\Text, X, Y, \ThemeData)
			EndIf
		EndWith
	EndProcedure
	
	Procedure ToolBar_CancelTip(*GadgetData.ToolBarData)
		With *GadgetData
			HideTooltip()
			If \TipTimer
				RemoveGadgetTimer(\TipTimer)
				\TipTimer = 0
			EndIf
		EndWith
	EndProcedure
	
	Procedure ToolBar_ChevronAt(*GadgetData.ToolBarData, Item, P)
		; #True when P sits on the chevron side of a mode button. Leaves the item list on an undefined element.
		With *GadgetData
			If Item > -1 And SelectElement(\Items(), Item) And \Items()\Type = #ToolBar_ModeButton
				ProcedureReturn Bool(P >= ToolBar_ItemOffset(*GadgetData, Item) + \ButtonSize - #ToolBar_Margin + 1)
			EndIf
		EndWith
		ProcedureReturn #False
	EndProcedure
	
	Procedure ToolBar_PartButton(*GadgetData.ToolBarData, Chevron)
		; The button meta under the cursor for the current item; the item list element must already be selected.
		With *GadgetData
			If \Items()\Type = #ToolBar_ModeButton And Chevron
				ProcedureReturn \Items()\ModeButton
			Else
				ProcedureReturn \Items()\Button
			EndIf
		EndWith
	EndProcedure
	
	Procedure ToolBar_ModeApply(*GadgetData.ToolBarData, *Item.ToolBar_Item, Mode)
		; Make Mode the active one: sync the menu's selection and put its icon on the icon side. Doesn't redraw the bar.
		Protected *SubGadget.PB_Gadget, *VListData.VerticalListData
		
		With *Item
			If Mode > -1 And Mode < \ModeCount
				\Mode = Mode
				SetGadgetState(\ModeList, Mode)
				*SubGadget = IsGadget(\ModeList)
				*VListData = *SubGadget\vt
				SelectElement(*VListData\Items(), Mode)
				\Button\TextBlock\Image = *VListData\Items()\Text\Image
				PrepareVectorTextBlock(@\Button\TextBlock)
			EndIf
		EndWith
	EndProcedure
	
	Procedure ToolBar_ModeMenuTimer(*GadgetData.ToolBarData, Timer)
		RemoveGadgetTimer(Timer)
		*GadgetData\ModeOpenItem = 0
	EndProcedure
	
	Procedure ToolBar_ModeWindowHandler()
		; The menu window lost activation: hide it. ModeOpenItem lingers 20 ms so a click on the chevron that
		; caused the deactivation reads as "close" instead of instantly reopening (same dance as the Combo).
		Protected Window = EventWindow(), *GadgetData.ToolBarData = GetProp_(WindowID(Window), "UITK_ToolBarData")
		
		AddGadgetTimer(*GadgetData, 20, @ToolBar_ModeMenuTimer())
		HideWindow(Window, #True)
	EndProcedure
	
	Procedure ToolBar_ModeListHandler()
		; A mode was picked in the dropdown.
		Protected Gadget = EventGadget()
		Protected *GadgetData.ToolBarData = GetProp_(GadgetID(Gadget), "UITK_ToolBarData")
		Protected *Item.ToolBar_Item = GetProp_(GadgetID(Gadget), "UITK_ToolBarItem")
		
		With *GadgetData
			ToolBar_ModeApply(*GadgetData, *Item, GetGadgetState(Gadget))
			HideWindow(*Item\ModeWindow, #True)
			\ModeOpenItem = 0
			ChangeCurrentElement(\Items(), *Item)
			\State = ListIndex(\Items())
			RedrawObject()
			PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
		EndWith
	EndProcedure
	
	Procedure ToolBar_ModeMenuShow(*GadgetData.ToolBarData, *Item.ToolBar_Item)
		Protected X, Y, Offset
		
		With *GadgetData
			ChangeCurrentElement(\Items(), *Item)
			Offset = ToolBar_ItemOffset(*GadgetData, ListIndex(\Items()))
			X = GadgetX(\Gadget, #PB_Gadget_ScreenCoordinate)
			Y = GadgetY(\Gadget, #PB_Gadget_ScreenCoordinate)
			If \Vertical
				X + \Width + 2
				Y + Offset
			Else
				X + Offset
				Y + \Height + 2
			EndIf
			SetWindowPosPoints(WindowID(*Item\ModeWindow), 0, X, Y, 0, 0, #SWP_NOZORDER | #SWP_NOREDRAW | #SWP_NOSIZE)
			HideWindow(*Item\ModeWindow, #False)
			SetActiveGadget(*Item\ModeList)
			\ModeOpenItem = *Item
		EndWith
	EndProcedure
	
	Procedure ToolBar_EventHandler(*GadgetData.ToolBarData, *Event.Event)
		Protected Redraw, Item, P, Chevron
		
		With *GadgetData
			If \Vertical
				P = *Event\MouseY
			Else
				P = *Event\MouseX
			EndIf
			
			Select *Event\EventType
				Case #MouseMove ;{
					Item = ToolBar_ItemAt(*GadgetData, P)
					Chevron = ToolBar_ChevronAt(*GadgetData, Item, P)
					If Item <> \MouseItem Or Chevron <> \MouseChevron
						; Move hover from the old button to the new one (the two sides of a mode button count as two buttons).
						If \MouseItem > -1 And SelectElement(\Items(), \MouseItem) And \Items()\Button
							ToolBar_Forward(ToolBar_PartButton(*GadgetData, \MouseChevron), #MouseLeave)
						EndIf
						If Item > -1 And SelectElement(\Items(), Item) And \Items()\Button
							ToolBar_Forward(ToolBar_PartButton(*GadgetData, Chevron), #MouseEnter)
						EndIf
						If Item <> \MouseItem
							; Any showing or pending tip is stale; arm a fresh delay.
							ToolBar_CancelTip(*GadgetData)
							If Item > -1
								\TipItem = Item
								\TipTimer = AddGadgetTimer(*GadgetData, #ToolBar_TipDelay, @ToolBar_TipShow())
							EndIf
						EndIf
						\MouseItem = Item
						\MouseChevron = Chevron
						Redraw = #True
					EndIf
					;}
				Case #MouseLeave ;{
					ToolBar_CancelTip(*GadgetData)
					If \MouseItem > -1 And SelectElement(\Items(), \MouseItem) And \Items()\Button
						ToolBar_Forward(ToolBar_PartButton(*GadgetData, \MouseChevron), #MouseLeave)
					EndIf
					If \MouseItem <> -1
						\MouseItem = -1
						\MouseChevron = #False
						Redraw = #True
					EndIf
					;}
				Case #LeftButtonDown ;{
					ToolBar_CancelTip(*GadgetData)	; A press means the user knows what they want
					Item = ToolBar_ItemAt(*GadgetData, P)
					Chevron = ToolBar_ChevronAt(*GadgetData, Item, P)
					If Item > -1 And SelectElement(\Items(), Item) And \Items()\Button And \Items()\Button\Enabled
						ToolBar_Forward(ToolBar_PartButton(*GadgetData, Chevron), #LeftButtonDown)
						If Chevron
							; The menu opens on press, like the Combo. If it was showing an instant ago, this press closed it.
							If \ModeOpenItem = @\Items()
								\ModeOpenItem = 0
							ElseIf \Items()\ModeCount
								ToolBar_ModeMenuShow(*GadgetData, @\Items())
							EndIf
						EndIf
						Redraw = #True
					EndIf
					;}
				Case #LeftClick ;{
					Item = ToolBar_ItemAt(*GadgetData, P)
					Chevron = ToolBar_ChevronAt(*GadgetData, Item, P)
					If Item > -1 And SelectElement(\Items(), Item) And \Items()\Button And \Items()\Button\Enabled
						If \Items()\Type = #ToolBar_ModeButton And Chevron
							\Items()\ModeButton\MouseState = #Warm	; release the press without posting a Change; the menu is already showing
						Else
							If \Items()\Type = #ToolBar_ModeButton And \Items()\ModeCount
								ToolBar_ModeApply(*GadgetData, @\Items(), (\Items()\Mode + 1) % \Items()\ModeCount)
							EndIf
							\State = Item
							ToolBar_Forward(\Items()\Button, #LeftClick)	; toggles + posts Change for the bar
						EndIf
					EndIf
					Redraw = #True
					;}
			EndSelect
			
			If Redraw
				RedrawObject()
			EndIf
		EndWith
		
		ProcedureReturn Redraw
	EndProcedure
	
	Procedure ToolBar_MakeButton(*GadgetData.ToolBarData, ImageID, Toggle)
		Protected *Button.ButtonData, BtnSize = *GadgetData\ButtonSize - #ToolBar_Margin * 2
		AllocateStructureX(*Button, ButtonData)
		Button_Meta(*Button, *GadgetData\ButtonTheme, *GadgetData\Gadget, 0, 0, BtnSize, BtnSize, "", (Bool(Toggle) * #Button_Toggle) | #Gadget_Meta)
		*Button\ParentWindow = *GadgetData\ParentWindow
		*Button\TextBlock\Image = ImageID
		PrepareVectorTextBlock(@*Button\TextBlock)
		ProcedureReturn *Button
	EndProcedure
	
	Procedure ToolBar_MakeModeButton(*GadgetData.ToolBarData, *NewItem.ToolBar_Item, ImageID)
		Protected *Button.ButtonData, BtnSize = *GadgetData\ButtonSize - #ToolBar_Margin * 2
		Protected *ModeButton.ButtonData, GadgetList
		
		; Icon side: shows the active mode's icon, a click cycles to the next mode
		AllocateStructureX(*Button, ButtonData)
		Button_Meta(*Button, *GadgetData\ButtonTheme, *GadgetData\Gadget, 0, 0, BtnSize, BtnSize, "", #Gadget_Meta)
		*Button\ParentWindow = *GadgetData\ParentWindow
		*Button\TextBlock\Image = ImageID
		
		; Chevron side: opens the mode menu. The triangle points along the direction the menu opens.
		AllocateStructureX(*ModeButton, ButtonData)
		If *GadgetData\Vertical
			*NewItem\ModeChevronIMG = CreateImage(#PB_Any, 4, 6, 32, #PB_Image_Transparent)
			StartVectorDrawing(ImageVectorOutput(*NewItem\ModeChevronIMG))
			MovePathCursor(0, 0)
			AddPathLine(4, 3)
			AddPathLine(0, 6)
			ClosePath()
			VectorSourceColor(*GadgetData\ThemeData\TextColor[#Cold])
			FillPath()
			StopVectorDrawing()
			Button_Meta(*ModeButton, *GadgetData\ButtonTheme, *GadgetData\Gadget, 0, 0, BtnSize, #ToolBar_ModeChevron_Size, "", #Gadget_Meta)
			
			*Button\CornerType = #Corner_Top
			*ModeButton\CornerType = #Corner_Bottom
		Else
			*NewItem\ModeChevronIMG = CreateImage(#PB_Any, 6, 4, 32, #PB_Image_Transparent)
			StartVectorDrawing(ImageVectorOutput(*NewItem\ModeChevronIMG))
			MovePathCursor(0, 0)
			AddPathLine(6, 0)
			AddPathLine(3, 4)
			ClosePath()
			VectorSourceColor(*GadgetData\ThemeData\TextColor[#Cold])
			FillPath()
			StopVectorDrawing()
			Button_Meta(*ModeButton, *GadgetData\ButtonTheme, *GadgetData\Gadget, 0, 0, #ToolBar_ModeChevron_Size, BtnSize, "", #Gadget_Meta)
			
			*Button\CornerType = #Corner_Left
			*ModeButton\CornerType = #Corner_Right
		EndIf
		*ModeButton\ParentWindow = *GadgetData\ParentWindow
		*ModeButton\TextBlock\Image = ImageID(*NewItem\ModeChevronIMG)
		
		PrepareVectorTextBlock(@*Button\TextBlock)
		PrepareVectorTextBlock(@*ModeButton\TextBlock)
		*NewItem\Button = *Button
		*NewItem\ModeButton = *ModeButton
		*NewItem\Mode = -1
		
		; Mode menu: borderless popup owning a VerticalList, opened under (or next to) the chevron - same recipe as the Combo.
		GadgetList = UseGadgetList(0)
		*NewItem\ModeWindow = OpenWindow(#PB_Any, 0, 0, #ToolBar_ModeMenuWidth, #VerticalList_ItemHeight + 2, "", #PB_Window_BorderLess | #PB_Window_Invisible, WindowID(*GadgetData\ParentWindow))
		SetWindowColor(*NewItem\ModeWindow, RGB(Red(*GadgetData\ThemeData\LineColor[#Warm]), Green(*GadgetData\ThemeData\LineColor[#Warm]), Blue(*GadgetData\ThemeData\LineColor[#Warm])))
		*NewItem\ModeList = VerticalList_Popup(1, 1, #ToolBar_ModeMenuWidth - 2, #VerticalList_ItemHeight)
		SetGadgetAttribute(*NewItem\ModeList, #Attribute_CornerRadius, 0)
		UseGadgetList(GadgetList)
		
		SetProp_(WindowID(*NewItem\ModeWindow), "UITK_ToolBarData", *GadgetData)
		SetProp_(GadgetID(*NewItem\ModeList), "UITK_ToolBarData", *GadgetData)
		SetProp_(GadgetID(*NewItem\ModeList), "UITK_ToolBarItem", *NewItem)
		BindEvent(#PB_Event_DeactivateWindow, @ToolBar_ModeWindowHandler(), *NewItem\ModeWindow)
		BindGadgetEvent(*NewItem\ModeList, @ToolBar_ModeListHandler(), #PB_EventType_Change)
		
		SetGadgetColor(*NewItem\ModeList, #Color_Shade_Cold, *GadgetData\ThemeData\BackColor[#Warm])
		SetGadgetColor(*NewItem\ModeList, #Color_Shade_Warm, *GadgetData\ThemeData\BackColor[#Hot])
		SetGadgetColor(*NewItem\ModeList, #Color_Shade_Hot, *GadgetData\ThemeData\BackColor[#Hot])
		SetGadgetColor(*NewItem\ModeList, #Color_Text_Cold, *GadgetData\ThemeData\TextColor[#Cold])
		SetGadgetColor(*NewItem\ModeList, #Color_Text_Warm, *GadgetData\ThemeData\TextColor[#Warm])
		SetGadgetColor(*NewItem\ModeList, #Color_Text_Hot, *GadgetData\ThemeData\TextColor[#Hot])
		
		ProcedureReturn *NewItem
	EndProcedure
	
	Procedure ToolBar_AddItem(*This.PB_Gadget, Position.l, *Text, ImageID, Flags.l)
		Protected *GadgetData.ToolBarData = *this\vt, *NewItem.ToolBar_Item
		
		If Flags = 0
			Flags = #Toolbar_DefaultButton
		EndIf
		
		With *GadgetData
			If Position > -1 And Position < ListSize(\Items())
				SelectElement(\Items(), Position)
				*NewItem = InsertElement(\Items())
			Else
				LastElement(\Items())
				*NewItem = AddElement(\Items())
			EndIf
			
			*NewItem\Text = PeekGadgetText(*Text)
			*NewItem\Type = Flags
			
			Select Flags
				Case #ToolBar_Separator
					*NewItem\Type = #ToolBar_Separator
				Case #ToolBar_ModeButton
					*NewItem = ToolBar_MakeModeButton(*GadgetData, *NewItem, ImageID)
					*NewItem\Type = #ToolBar_ModeButton
				Default
					*NewItem\Type = #Toolbar_DefaultButton
					*NewItem\Button = ToolBar_MakeButton(*GadgetData, ImageID, Bool(Flags = #ToolBar_Toggle))
			EndSelect
			
			ChangeCurrentElement(\Items(), *NewItem)
			Position = ListIndex(\Items())
			\State = IndexAfterInsert(\State, Position)
			\MouseItem = -1
			\PressedItem = -1
			\TipItem = -1
			RedrawObject()
		EndWith
		
		ProcedureReturn Position
	EndProcedure
	
	Procedure ToolBarAddMode(Gadget, Item, Text.s, ImageID = 0)
		Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.ToolBarData
		Protected *SubGadget.PB_Gadget, *VListData.VerticalListData, Mode, MenuWidth
		
		If *this = 0
			ProcedureReturn -1
		EndIf
		*GadgetData = *this\vt
		
		With *GadgetData
			If Item > -1 And SelectElement(\Items(), Item) And \Items()\Type = #ToolBar_ModeButton
				Mode = \Items()\ModeCount
				AddGadgetItem(\Items()\ModeList, -1, Text, ImageID)
				\Items()\ModeCount + 1
				
				; Grow the popup to fit the widest mode name; past #ToolBar_ModeMenuMaxItem entries the list scrolls instead.
				*SubGadget = IsGadget(\Items()\ModeList)
				*VListData = *SubGadget\vt
				SelectElement(*VListData\Items(), Mode)
				MenuWidth = GadgetWidth(\Items()\ModeList)
				If *VListData\Items()\Text\RequiredWidth + #VerticalList_Margin * 2 + #VerticalList_IconWidth > MenuWidth
					MenuWidth = *VListData\Items()\Text\RequiredWidth + #VerticalList_Margin * 2 + #VerticalList_IconWidth
				EndIf
				If \Items()\ModeCount <= #ToolBar_ModeMenuMaxItem
					ResizeWindow(\Items()\ModeWindow, #PB_Ignore, #PB_Ignore, MenuWidth + 2, \Items()\ModeCount * *VListData\ItemHeight + 2)
					ResizeGadget(\Items()\ModeList, #PB_Ignore, #PB_Ignore, MenuWidth, \Items()\ModeCount * *VListData\ItemHeight)
				ElseIf MenuWidth <> GadgetWidth(\Items()\ModeList)
					ResizeWindow(\Items()\ModeWindow, #PB_Ignore, #PB_Ignore, MenuWidth + 2, #PB_Ignore)
					ResizeGadget(\Items()\ModeList, #PB_Ignore, #PB_Ignore, MenuWidth, #PB_Ignore)
				EndIf
				
				; The first mode becomes the active one and takes over the icon side.
				If \Items()\ModeCount = 1
					ToolBar_ModeApply(*GadgetData, @\Items(), 0)
					RedrawObject()
				EndIf
				
				ProcedureReturn Mode
			EndIf
		EndWith
		
		ProcedureReturn -1
	EndProcedure
	
	Procedure ToolBarGetMode(Gadget, Item)
		Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.ToolBarData
		
		If *this
			*GadgetData = *this\vt
			If Item > -1 And SelectElement(*GadgetData\Items(), Item) And *GadgetData\Items()\Type = #ToolBar_ModeButton
				ProcedureReturn *GadgetData\Items()\Mode
			EndIf
		EndIf
		
		ProcedureReturn -1
	EndProcedure
	
	Procedure ToolBarSetMode(Gadget, Item, Mode)
		Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.ToolBarData
		
		If *this
			*GadgetData = *this\vt
			With *GadgetData
				If Item > -1 And SelectElement(\Items(), Item) And \Items()\Type = #ToolBar_ModeButton And Mode > -1 And Mode < \Items()\ModeCount
					If \Items()\Mode <> Mode
						ToolBar_ModeApply(*GadgetData, @\Items(), Mode)
						RedrawObject()
					EndIf
					ProcedureReturn #True
				EndIf
			EndWith
		EndIf
	EndProcedure
	
	Procedure ToolBar_FreeItem(*GadgetData.ToolBarData, *Item.ToolBar_Item)
		With *Item
			If \Button
				FreeStructureX(\Button)
			EndIf
			If \Type = #ToolBar_ModeButton
				If *GadgetData\ModeOpenItem = *Item
					*GadgetData\ModeOpenItem = 0
				EndIf
				If \ModeButton
					FreeStructureX(\ModeButton)
				EndIf
				If IsImage(\ModeChevronIMG)
					FreeImage(\ModeChevronIMG)
				EndIf
				If IsGadget(\ModeList)
					UnbindGadgetEvent(\ModeList, @ToolBar_ModeListHandler(), #PB_EventType_Change)
					FreeGadget(\ModeList)
				EndIf
				If IsWindow(\ModeWindow)
					UnbindEvent(#PB_Event_DeactivateWindow, @ToolBar_ModeWindowHandler(), \ModeWindow)
					CloseWindowLater(\ModeWindow)
				EndIf
			EndIf
		EndWith
	EndProcedure
	
	Procedure ToolBar_RemoveItem(*This.PB_Gadget, Position.l)
		Protected *GadgetData.ToolBarData = *this\vt
		With *GadgetData
			If Position > -1 And SelectElement(\Items(), Position)
				ToolBar_FreeItem(*GadgetData, @\Items())
				DeleteElement(\Items())
				\State = IndexAfterRemove(\State, Position)
				\MouseItem = -1
				\TipItem = -1
				\PressedItem = -1
				RedrawObject()
				ProcedureReturn #True
			EndIf
		EndWith
	EndProcedure
	
	Procedure ToolBar_ClearItems(*This.PB_Gadget)
		Protected *GadgetData.ToolBarData = *this\vt
		With *GadgetData
			ForEach \Items()
				ToolBar_FreeItem(*GadgetData, @\Items())
			Next
			ClearList(\Items())
			\State = -1
			\MouseItem = -1
			\PressedItem = -1
			RedrawObject()
		EndWith
	EndProcedure
	
	Procedure ToolBar_CountItem(*This.PB_Gadget)
		Protected *GadgetData.ToolBarData = *this\vt
		ProcedureReturn ListSize(*GadgetData\Items())
	EndProcedure
	
	Procedure ToolBar_GetItemState(*This.PB_Gadget, Position.l)
		Protected *GadgetData.ToolBarData = *this\vt, Result
		With *GadgetData
			If Position > -1 And Position < ListSize(\Items())
				SelectElement(\Items(), Position)
				If \Items()\Button
					; Disabled is the dominant state; otherwise report the toggle.
					If Not \Items()\Button\Enabled
						Result = #Item_State_Disabled
					ElseIf \Items()\Button\State
						Result = #Item_State_Toggled
					Else
						Result = #Item_State_Untoggled
					EndIf
				EndIf
			EndIf
		EndWith
		ProcedureReturn Result
	EndProcedure
	
	Procedure ToolBar_SetItemState(*This.PB_Gadget, Position.l, State.l)
		Protected *GadgetData.ToolBarData = *this\vt, Changed
		With *GadgetData
			If Position > -1 And SelectElement(\Items(), Position) And \Items()\Button
				Select State
					Case #Item_State_Untoggled		; also matches #False
						If \Items()\Button\Toggle And \Items()\Button\State <> #False
							\Items()\Button\State = #False
							Changed = #True
						EndIf
					Case #Item_State_Toggled		; also matches #True
						If \Items()\Button\Toggle And \Items()\Button\State <> #Hot
							\Items()\Button\State = #Hot
							Changed = #True
						EndIf
					Case #Item_State_Enabled
						If Not \Items()\Button\Enabled
							\Items()\Button\Enabled = #True
							Changed = #True
						EndIf
						If \Items()\Type = #ToolBar_ModeButton And Not \Items()\ModeButton\Enabled
							\Items()\ModeButton\Enabled = #True
							Changed = #True
						EndIf
					Case #Item_State_Disabled
						If \Items()\Button\Enabled
							\Items()\Button\Enabled = #False
							Changed = #True
						EndIf
						If \Items()\Type = #ToolBar_ModeButton And \Items()\ModeButton\Enabled
							\Items()\ModeButton\Enabled = #False
							Changed = #True
						EndIf
				EndSelect
				If Changed
					RedrawObject()
				EndIf
			EndIf
		EndWith
	EndProcedure
	
	Procedure ToolBar_GetItemImage(*This.PB_Gadget, Position)
		Protected *GadgetData.ToolBarData = *this\vt
		With *GadgetData
			If Position > -1 And Position < ListSize(\Items())
				SelectElement(\Items(), Position)
				If \Items()\Button
					ProcedureReturn \Items()\Button\TextBlock\Image
				EndIf
			EndIf
		EndWith
	EndProcedure
	
	Procedure ToolBar_Resize(*This.PB_Gadget, x.l, y.l, Width.l, Height.l)
		Protected *GadgetData.ToolBarData = *this\vt, BtnSize
		
		*this\VT = *GadgetData\OriginalVT
		ResizeGadget(*GadgetData\Gadget, x, y, Width, Height)
		*this\VT = *GadgetData
		
		With *GadgetData
			\Width = GadgetWidth(\Gadget)
			\Height = GadgetHeight(\Gadget)
			If \Vertical
				\ButtonSize = \Width - \Border * 2
			Else
				\ButtonSize = \Height - \Border * 2
			EndIf
			BtnSize = \ButtonSize - #ToolBar_Margin * 2
			
			BeginMeasuring()	
			ForEach \Items()
				If \Items()\Button
					\Items()\Button\Width = BtnSize
					\Items()\Button\Height = BtnSize
					\Items()\Button\TextBlock\Width = BtnSize
					\Items()\Button\TextBlock\Height = BtnSize
					PrepareVectorTextBlock(@\Items()\Button\TextBlock)
				EndIf
				If \Items()\Type = #ToolBar_ModeButton And \Items()\ModeButton
					If \Vertical
						\Items()\ModeButton\Width = BtnSize
						\Items()\ModeButton\Height = #ToolBar_ModeChevron_Size
					Else
						\Items()\ModeButton\Width = #ToolBar_ModeChevron_Size
						\Items()\ModeButton\Height = BtnSize
					EndIf
					\Items()\ModeButton\TextBlock\Width = \Items()\ModeButton\Width
					\Items()\ModeButton\TextBlock\Height = \Items()\ModeButton\Height
					PrepareVectorTextBlock(@\Items()\ModeButton\TextBlock)
				EndIf
			Next
			EndMeasuring()
			
			RedrawObject()
		EndWith
	EndProcedure
	
	Procedure ToolBar_Free(*This.PB_Gadget)
		Protected *GadgetData.ToolBarData = *this\vt
		
		With *GadgetData
			ToolBar_CancelTip(*GadgetData)
			
			ForEach \Items()
				ToolBar_FreeItem(*GadgetData, @\Items())
			Next
			If \ButtonTheme
				FreeStructureX(\ButtonTheme)
			EndIf
		EndWith
		
		ProcedureReturn Default_FreeGadget(*this)
	EndProcedure
	
	Procedure ToolBar_Meta(*GadgetData.ToolBarData, *ThemeData, Gadget, x, y, Width, Height, Flags)
		*GadgetData\ThemeData = *ThemeData
		InitializeObject(ToolBar)
		
		With *GadgetData
			\Vertical = Bool(Flags & #Gadget_Vertical)
			If \Vertical
				\ButtonSize = \Width - \Border * 2
			Else
				\ButtonSize = \Height - \Border * 2
			EndIf
			\State = -1
			\MouseItem = -1
			\PressedItem = -1
			
			; Shared palette for the button metas: nothing when cold, the bar's ShadeColor on hover/press,
			; so Button_Redraw reproduces the flat-until-hover ToolBar look.
			AllocateStructureX(\ButtonTheme, Theme)
			CopyStructure(\ThemeData, \ButtonTheme, Theme)
			\ButtonTheme\BackColor[#Cold]		= 0
			\ButtonTheme\BackColor[#Warm]		= \ThemeData\ShadeColor[#Warm]
			\ButtonTheme\BackColor[#Hot]		= \ThemeData\ShadeColor[#Hot]
			\ButtonTheme\BackColor[#Disabled]	= 0
			
			\VT\AddGadgetItem3 = @ToolBar_AddItem()
			\VT\RemoveGadgetItem = @ToolBar_RemoveItem()
			\VT\ClearGadgetItemList = @ToolBar_ClearItems()
			\VT\ResizeGadget = @ToolBar_Resize()
			\VT\CountGadgetItems = @ToolBar_CountItem()
			\VT\GetGadgetItemState = @ToolBar_GetItemState()
			\VT\SetGadgetItemState = @ToolBar_SetItemState()
			\VT\GetGadgetItemImage = @ToolBar_GetItemImage()
			\VT\FreeGadget = @ToolBar_Free()
			
			; Enable only the needed events
			\SupportedEvent[#MouseMove] = #True
			\SupportedEvent[#MouseLeave] = #True
			\SupportedEvent[#LeftButtonDown] = #True
			\SupportedEvent[#LeftButtonUp] = #True
			\SupportedEvent[#LeftClick] = #True
		EndWith
	EndProcedure
	
	Procedure ToolBar(Gadget, x, y, Width, Height, Flags = #Default)
		Protected Result, *this.PB_Gadget, *GadgetData.ToolBarData, *ThemeData
		
		Result = CanvasGadget(Gadget, x, y, Width, Height)
		
		If Result
			CreateGadgetObject(ToolBarData)
			ToolBar_Meta(*GadgetData, *ThemeData, Gadget, x, y, Width, Height, Flags)
			
			RedrawObject()
		EndIf
		
		ProcedureReturn Result
	EndProcedure
	;}
	
	; Specialist gadgets
	CompilerIf Defined(EnableLayerList, #PB_Module)
		IncludeFile "LayerList.pbi"
	CompilerEndIf
	
	CompilerIf Defined(EnableParameterList, #PB_Module)
		IncludeFile "ParameterList.pbi"
	CompilerEndIf
	
	CompilerIf Defined(EnableTimeline, #PB_Module)
		IncludeFile "TimeLine.pbi"
	CompilerEndIf
	
	CompilerIf Defined(EnableSequencer, #PB_Module)
		IncludeFile "Sequencer.pbi"
	CompilerEndIf
	
	CompilerIf Defined(EnableAssetGrid, #PB_Module)
		IncludeFile "AssetGrid.pbi"
	CompilerEndIf
	
	CompilerIf Defined(EnableAssetList, #PB_Module)
		IncludeFile "AssetList.pbi"
	CompilerEndIf
EndModule


















; IDE Options = PureBasic 6.50 (Windows - x64)
; CursorPosition = 14813
; FirstLine = 25
; Folding = AAAACAA9x-zAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAwhAAAAwfAMAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAg-
; EnableXP
; DPIAware