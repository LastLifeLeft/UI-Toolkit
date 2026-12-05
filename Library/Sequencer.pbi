#Sequencer_List_Width = 172				; a multiple of 4, as the ruler's height
#Sequencer_List_Margin = 8
#Sequencer_Fold_Size = 14
#Sequencer_Label_Indent = 26				; always reserved, so a name never shifts sideways when its row gains a fold
#Sequencer_Channel_Indent = 40
#Sequencer_Ruler_Height = 32				; a multiple of 4, so it ends on a whole pixel at every 25% step of scaling: the ruler and the rows repaint apart
#Sequencer_Item_Height = 30
#Sequencer_Channel_Height = 24
#Sequencer_Pad = 12							; room before zero and past the end, so a mark sitting on either is drawn whole
#Sequencer_TrackBarThickness = 7

#Sequencer_Key_Size = 5						; half-height of a key's diamond
#Sequencer_Summary_Size = 4
#Sequencer_Summary_Y = 13					; centre of a row's own diamonds, clear of its range strip
#Sequencer_Key_Grab = 6
#Sequencer_Flag_Grab = 4
#Sequencer_Bar_Margin = 4
#Sequencer_Bar_Radius = 3
#Sequencer_Bar_Strip = 3
#Sequencer_Cycle_Tick = 4					; a bar's repeat, notched in from its top and its foot
#Sequencer_Cycle_Spacing = 4				; repeats closer than this are not ticked at all
#Sequencer_Range_Zone = 10					; the bottom of a row's band, where its range is held
#Sequencer_Range_Grab = 6
#Sequencer_Range_Knob = 3.5

#Sequencer_Ruler_MinSpacing = 8
#Sequencer_Ruler_LabelSpacing = 50
#Sequencer_Ruler_MinorTick = 5
#Sequencer_Ruler_MajorTick = 10
#Sequencer_Player_Width = 11
#Sequencer_Player_Height = 12
#Sequencer_Player_Grab = 6
#Sequencer_PlayRange_Grab = 5				; an end of the play range is held this near, on the ruler
#Sequencer_PlayRange_Foot = 5				; the bracket at either end of the play range
#Sequencer_PlayRange_Top = 15				; …which starts under the ruler's labels

#Sequencer_Drag_Distance = 3
#Sequencer_Hatch_Pitch = 6
#Sequencer_MaxScale = 3000					; points per second at the closest zoom
#Sequencer_ZoomStep = 1.25
#Sequencer_SameTime = 0.0005				; closer than this, two marks are at the same moment

#Sequencer_Curve_Point = 4.5				; half-height of a key's diamond on a curve
#Sequencer_Curve_Grab = 7
#Sequencer_Curve_LineGrab = 5
#Sequencer_Band_Label = 18					; room over a band's curves for its name
#Sequencer_Band_Gap = 8
#Sequencer_Grid_Spacing = 24				; the value lines are never closer than this

Enumeration ; What the pointer is doing
	#Sequencer_Action_None
	#Sequencer_Action_MarkInit
	#Sequencer_Action_MarkDrag
	#Sequencer_Action_RangeDrag
	#Sequencer_Action_BoxInit
	#Sequencer_Action_BoxDrag
	#Sequencer_Action_PlayheadDrag
	#Sequencer_Action_CurveInit
	#Sequencer_Action_CurveDrag
	#Sequencer_Action_PlayRangeDrag
	#Sequencer_Action_PlayRangeSweep
	#Sequencer_Action_LengthDrag
EndEnumeration

Enumeration ; Which end of a range the pointer holds
	#Sequencer_Edge_None
	#Sequencer_Edge_From
	#Sequencer_Edge_To
EndEnumeration

CompilerIf #PB_Compiler_OS = #PB_OS_MacOS		; 4/3 of the Windows sizes, as the core fonts
	Global Sequencer_NameFont = FontID(LoadFont(#PB_Any, "Helvetica Neue", 13, #PB_Font_HighQuality | #PB_Font_Bold))
	Global Sequencer_Font = FontID(LoadFont(#PB_Any, "Helvetica Neue", 12, #PB_Font_HighQuality))
	Global Sequencer_SmallFont = FontID(LoadFont(#PB_Any, "Helvetica Neue", 11, #PB_Font_HighQuality))
CompilerElseIf #PB_Compiler_OS = #PB_OS_Linux
	Global Sequencer_NameFont = FontID(LoadFont(#PB_Any, "Sans", 10, #PB_Font_HighQuality | #PB_Font_Bold))
	Global Sequencer_Font = FontID(LoadFont(#PB_Any, "Sans", 9, #PB_Font_HighQuality))
	Global Sequencer_SmallFont = FontID(LoadFont(#PB_Any, "Sans", 8, #PB_Font_HighQuality))
CompilerElse
	Global Sequencer_NameFont = FontID(LoadFont(#PB_Any, "Segoe UI Semibold", 10, #PB_Font_HighQuality))
	Global Sequencer_Font = FontID(LoadFont(#PB_Any, "Segoe UI", 9, #PB_Font_HighQuality))
	Global Sequencer_SmallFont = FontID(LoadFont(#PB_Any, "Segoe UI", 8, #PB_Font_HighQuality))
CompilerEndIf

Structure Sequencer_Mark
	Time.d
	Text.s
	Color.l									; 0 for the theme's
	Selected.b
	Period.l								; a bar's cycle in milliseconds, 0 for none: ticked wherever it repeats
	Once.b									; …or played once: ticked where it ends, and faint after
	Length.d								; a span's, in seconds: a flag drawn as a bar of its own length, its end dragged; 0 for none
	Width.f									; a flag's label, as last drawn: it takes clicks too
	*Item.Sequencer_Item
	*Channel.Sequencer_Channel				; 0 for a flag on the row itself
	*Data
EndStructure

Structure Sequencer_Channel
	Text.s
	Kind.b									; #Sequencer_Keys / #Sequencer_Bars
	List Marks.Sequencer_Mark()				; in time order
EndStructure

Structure Sequencer_Item
	Text.s
	Caption.s								; dim, against the column's right edge
	Note.s									; said in the band while it holds nothing
	*Data
	Y.l
	Height.l
	Folded.b
	HasRange.b
	FlagBars.b								; its flags drawn as bars, each running until the next
	Picked.b								; picked alongside the current row, by a Ctrl+click on its name
	RangeStart.d
	RangeEnd.d
	List Channels.Sequencer_Channel()
	List Flags.Sequencer_Mark()				; in time order
EndStructure

Structure Sequencer_Shown
	Time.d
	*Mark.Sequencer_Mark
EndStructure

Structure Sequencer_Summary
	Time.d
	Selected.b
EndStructure

Structure Sequencer_CurvePoint
	Time.d
	Value.d
	*Data									; the mark it stands for
EndStructure

Structure Sequencer_Curve
	Band.l
	Text.s									; its name in its band's legend
	Color.l
	Hidden.b
	LegendX.f								; its legend entry, as last drawn: it takes clicks
	LegendWidth.f
	From.d									; the first sample's time
	Interval.d								; and the time between two
	Count.l
	Array Samples.d(0)
	List Points.Sequencer_CurvePoint()		; in time order
EndStructure

Structure Sequencer_Band
	Text.s
	Unit.s
	Low.d									; the values it shows, fitted to its curves
	High.d
EndStructure

Structure SequencerData Extends GadgetData
	BodyWidth.l
	BodyHeight.l
	InternalHeight.l
	
	RedrawList.b
	RedrawRuler.b
	RedrawBody.b
	RedrawAll.b
	RedrawOverlay.b							; the playhead or the box moved and nothing else: blit the body cache and draw over it
	BodyCache.i
	BodyCacheValid.b
	InDraw.b								; inside Sequencer_Draw, where the cache is current; a bare RedrawObject() paints direct instead
	
	Duration.d
	Playhead.d
	PlayFrom.d								; the play range; none while PlayTo <= PlayFrom
	PlayTo.d
	Looping.b
	PlayAnchor.d							; where a sweep of a new play range began
	*LengthMark.Sequencer_Mark				; the span whose end is being dragged
	DragLength.d
	FrameRate.l								; what drags snap to; 0 for nothing
	Scale.d									; points per second
	Fitted.b								; the scale follows the width until the user zooms
	
	Action.b								; #Sequencer_Action_*
	DragOriginX.l
	DragOriginY.l
	DragTime.d								; time under the pointer when the button went down
	GrabTime.d								; the grabbed mark's own time: it is what snaps
	DragDelta.d								; how far every selected mark would move
	DragEdge.b
	DragFrom.d
	DragTo.d
	*DragItem.Sequencer_Item
	BoxX.l
	BoxY.l
	BoxAdd.b
	*SoloMark.Sequencer_Mark				; pressed while already selected: a release without a drag picks it out of the group
	*SoloItem.Sequencer_Item				; …or the same for a row's diamond, at SoloTime
	SoloTime.d
	
	HoverItem.l
	HoverFold.b
	*HoverMark.Sequencer_Mark
	*HoverSummary.Sequencer_Item
	HoverSummaryTime.d
	*HoverRange.Sequencer_Item
	EditCursor.i
	
	VisibleVerticalScrollBar.b
	*VScrollBar.ScrollBarData
	
	VisibleHorizontalScrollBar.b
	*HScrollBar.ScrollBarData				; in milliseconds
	
	List Items.Sequencer_Item()
	List *Selection.Sequencer_Mark()		; the first is the one a caller shows
	
	CurveMode.b								; the body draws the curves it is given, in bands, rather than the rows
	CurveFitStale.b
	CurveNote.s								; said in the body while it has no curves
	List Bands.Sequencer_Band()
	List Curves.Sequencer_Curve()
	*CurveHover.Sequencer_CurvePoint
	CurveHoverCurve.l						; the curve under the pointer, by a key or by its line - -1 for none
	CurveHoverX.l							; where the pointer is on that line
	CurveHoverY.l
	LegendHover.l							; the curve whose legend entry is under the pointer, -1 for none
	Map CurveHidden.b()						; by band and curve name, so a curve stays hidden as the host rebuilds them
	*CurveDrag.Sequencer_CurvePoint
	CurveDragCurve.l
	CurveDragTime.d							; where the drag has the key now
	CurveDragValue.d
	*CurveDoneData							; what the last drag let go, for GetSequencerCurveDrag
	CurveDoneCurve.l
	CurveDoneTime.d
	CurveDoneValue.d
EndStructure

Declare Sequencer_EventHandler(*GadgetData.SequencerData, *Event.Event)
Declare Sequencer_Redraw(*GadgetData.SequencerData)

;- Geometry
Procedure.d Sequencer_Clamp(Value.d, Min.d, Max.d)
	If Value < Min
		ProcedureReturn Min
	ElseIf Value > Max
		ProcedureReturn Max
	EndIf
	ProcedureReturn Value
EndProcedure

Procedure.d Sequencer_Left(*GadgetData.SequencerData)
	ProcedureReturn *GadgetData\HScrollBar\State * 0.001
EndProcedure

Procedure.d Sequencer_TimeToX(*GadgetData.SequencerData, Time.d)
	; Gadget-local, like the pointer. Drawing and hit-testing both come through here so they cannot drift apart.
	ProcedureReturn #Sequencer_List_Width + #Sequencer_Pad + (Time - Sequencer_Left(*GadgetData)) * *GadgetData\Scale
EndProcedure

Procedure.d Sequencer_XToTime(*GadgetData.SequencerData, X.d)
	ProcedureReturn Sequencer_Left(*GadgetData) + (X - #Sequencer_List_Width - #Sequencer_Pad) / *GadgetData\Scale
EndProcedure

Procedure.d Sequencer_Snap(*GadgetData.SequencerData, Time.d)
	If *GadgetData\FrameRate > 0
		ProcedureReturn Round(Time * *GadgetData\FrameRate, #PB_Round_Nearest) / *GadgetData\FrameRate
	EndIf
	ProcedureReturn Time
EndProcedure

Procedure.d Sequencer_FitScale(*GadgetData.SequencerData)
	ProcedureReturn Max(*GadgetData\BodyWidth - #Sequencer_Pad * 2, 1) / *GadgetData\Duration
EndProcedure

Procedure Sequencer_ItemTop(*GadgetData.SequencerData, *Item.Sequencer_Item)
	ProcedureReturn #Sequencer_Ruler_Height + *Item\Y - *GadgetData\VScrollBar\State
EndProcedure

Procedure Sequencer_IndexOf(*GadgetData.SequencerData, *Item)
	ForEach *GadgetData\Items()
		If @*GadgetData\Items() = *Item
			ProcedureReturn ListIndex(*GadgetData\Items())
		EndIf
	Next
	
	ProcedureReturn -1
EndProcedure

Procedure Sequencer_Layout(*GadgetData.SequencerData)
	Protected Y
	
	With *GadgetData
		ForEach \Items()
			\Items()\Y = Y
			\Items()\Height = #Sequencer_Item_Height
			If Not \Items()\Folded
				\Items()\Height + ListSize(\Items()\Channels()) * #Sequencer_Channel_Height
			EndIf
			Y + \Items()\Height
		Next
		
		\InternalHeight = Y
		\VisibleVerticalScrollBar = Bool(\InternalHeight > \BodyHeight)
		ScrollBar_SetAttribute_Meta(\VScrollBar, #ScrollBar_Maximum, Max(\InternalHeight, 1))
		ScrollBar_SetAttribute_Meta(\VScrollBar, #ScrollBar_PageLength, Max(\BodyHeight, 1))
		ScrollBar_SetState_Meta(\VScrollBar, \VScrollBar\State)
	EndWith
EndProcedure

Procedure Sequencer_UpdateHScrollBar(*GadgetData.SequencerData)
	; The bar counts milliseconds, so the zoom only ever changes its page length.
	Protected Total = Max(Round(*GadgetData\Duration * 1000, #PB_Round_Up), 1), Span
	
	With *GadgetData
		If \Fitted
			\Scale = Sequencer_FitScale(*GadgetData)
		EndIf
		\Scale = Sequencer_Clamp(\Scale, Sequencer_FitScale(*GadgetData), #Sequencer_MaxScale)
		
		Span = Round(Max(\BodyWidth - #Sequencer_Pad * 2, 1) / \Scale * 1000, #PB_Round_Down)
		\VisibleHorizontalScrollBar = Bool(Span < Total)
		ScrollBar_SetAttribute_Meta(\HScrollBar, #ScrollBar_Maximum, Total)
		ScrollBar_SetAttribute_Meta(\HScrollBar, #ScrollBar_PageLength, Min(Span, Total))
		ScrollBar_SetState_Meta(\HScrollBar, \HScrollBar\State)
	EndWith
EndProcedure

Procedure Sequencer_ItemAt(*GadgetData.SequencerData, Y, *Band.Integer = 0)
	; Gadget-local Y to a row, leaving \Items() on it. *Band is -1 for the row's own band, else the channel. -1 off the rows.
	Protected Local
	
	With *GadgetData
		If Y < #Sequencer_Ruler_Height Or Y >= #Sequencer_Ruler_Height + \BodyHeight
			ProcedureReturn -1
		EndIf
		
		Local = Y - #Sequencer_Ruler_Height + \VScrollBar\State
		
		ForEach \Items()
			If Local >= \Items()\Y And Local < \Items()\Y + \Items()\Height
				If *Band
					If Local - \Items()\Y < #Sequencer_Item_Height
						*Band\i = -1
					Else
						*Band\i = (Local - \Items()\Y - #Sequencer_Item_Height) / #Sequencer_Channel_Height
					EndIf
				EndIf
				ProcedureReturn ListIndex(\Items())
			EndIf
		Next
	EndWith
	
	ProcedureReturn -1
EndProcedure

Procedure Sequencer_FoldAt(*GadgetData.SequencerData, X, Y)
	If X < #Sequencer_List_Margin Or X >= #Sequencer_Label_Indent Or Sequencer_ItemAt(*GadgetData, Y) < 0
		ProcedureReturn #False
	EndIf
	
	ProcedureReturn Bool(ListSize(*GadgetData\Items()\Channels()) And Y < Sequencer_ItemTop(*GadgetData, @*GadgetData\Items()) + #Sequencer_Item_Height)
EndProcedure

Procedure.d Sequencer_ShownTime(*GadgetData.SequencerData, *Mark.Sequencer_Mark)
	If *Mark\Selected And *GadgetData\Action = #Sequencer_Action_MarkDrag
		ProcedureReturn *Mark\Time + *GadgetData\DragDelta
	EndIf
	ProcedureReturn *Mark\Time
EndProcedure

Procedure Sequencer_SortMarks(List Marks.Sequencer_Mark())
	; MoveElement relinks rather than reallocates, so a mark the caller holds survives being retimed.
	Protected NewList Order.Sequencer_Shown()
	
	ForEach Marks()
		AddElement(Order())
		Order()\Time = Marks()\Time
		Order()\Mark = @Marks()
	Next
	
	SortStructuredList(Order(), #PB_Sort_Ascending, OffsetOf(Sequencer_Shown\Time), #PB_Double)
	
	ForEach Order()
		ChangeCurrentElement(Marks(), Order()\Mark)
		MoveElement(Marks(), #PB_List_Last)
	Next
EndProcedure

Procedure Sequencer_CollectSummary(*GadgetData.SequencerData, *Item.Sequencer_Item, List Summary.Sequencer_Summary())
	; One diamond per moment anything in the row happens, lit when any mark there is selected.
	Protected *Kept.Sequencer_Summary
	
	ClearList(Summary())
	
	ForEach *Item\Channels()
		ForEach *Item\Channels()\Marks()
			AddElement(Summary())
			Summary()\Time = Sequencer_ShownTime(*GadgetData, @*Item\Channels()\Marks())
			Summary()\Selected = *Item\Channels()\Marks()\Selected
		Next
	Next
	
	SortStructuredList(Summary(), #PB_Sort_Ascending, OffsetOf(Sequencer_Summary\Time), #PB_Double)
	
	ForEach Summary()
		If *Kept And Summary()\Time - *Kept\Time < #Sequencer_SameTime
			*Kept\Selected = Bool(*Kept\Selected Or Summary()\Selected)
			DeleteElement(Summary())
		Else
			*Kept = @Summary()
		EndIf
	Next
EndProcedure

Procedure Sequencer_MarksAt(*Item.Sequencer_Item, Time.d, List *Found.Sequencer_Mark())
	ClearList(*Found())
	
	ForEach *Item\Channels()
		ForEach *Item\Channels()\Marks()
			If Abs(*Item\Channels()\Marks()\Time - Time) < #Sequencer_SameTime
				AddElement(*Found())
				*Found() = @*Item\Channels()\Marks()
			EndIf
		Next
	Next
EndProcedure

;- Hit testing
Procedure.i Sequencer_MarkAt(*GadgetData.SequencerData, X, Y)
	; A flag on a row's own band, a key, or whichever bar the point falls inside.
	Protected Band, *Item.Sequencer_Item, *Channel.Sequencer_Channel, MarkX.d, Distance.d, Best.d, *Best
	
	With *GadgetData
		If X < #Sequencer_List_Width Or X >= #Sequencer_List_Width + \BodyWidth Or Sequencer_ItemAt(*GadgetData, Y, @Band) < 0
			ProcedureReturn #Null
		EndIf
		
		*Item = @\Items()
		
		If Band < 0 And *Item\FlagBars ;{ The row's own flags drawn as bars: the last to start before the point runs under it
			ForEach *Item\Flags()
				If X >= Sequencer_TimeToX(*GadgetData, *Item\Flags()\Time) - #Sequencer_Key_Grab
					If *Item\Flags()\Length <= 0 Or X <= Sequencer_TimeToX(*GadgetData, *Item\Flags()\Time + *Item\Flags()\Length) + #Sequencer_Key_Grab
						*Best = @*Item\Flags()
					EndIf
				Else
					Break
				EndIf
			Next

			If *Best And X > Sequencer_TimeToX(*GadgetData, \Duration) + #Sequencer_Key_Grab
				*Best = #Null
			EndIf

			ProcedureReturn *Best
			;}
		EndIf

		If Band < 0 ;{ The row's own flags, by their line and then by their label
			Best = #Sequencer_Flag_Grab + 0.5
			
			ForEach *Item\Flags()
				MarkX = Sequencer_TimeToX(*GadgetData, *Item\Flags()\Time)
				Distance = Abs(X - MarkX)
				If Distance <= Best
					Best = Distance
					*Best = @*Item\Flags()
				EndIf
			Next
			
			If Not *Best
				ForEach *Item\Flags()
					MarkX = Sequencer_TimeToX(*GadgetData, *Item\Flags()\Time)
					If X > MarkX And X <= MarkX + 5 + *Item\Flags()\Width
						*Best = @*Item\Flags()
					EndIf
				Next
			EndIf
			
			ProcedureReturn *Best
			;}
		EndIf
		
		If Not SelectElement(*Item\Channels(), Band)
			ProcedureReturn #Null
		EndIf
		*Channel = @*Item\Channels()
		
		If *Channel\Kind = #Sequencer_Bars ;{ The last bar to start before the point runs under it
			ForEach *Channel\Marks()
				If X >= Sequencer_TimeToX(*GadgetData, *Channel\Marks()\Time) - #Sequencer_Key_Grab
					*Best = @*Channel\Marks()
				Else
					Break
				EndIf
			Next
			
			If *Best And X > Sequencer_TimeToX(*GadgetData, \Duration) + #Sequencer_Key_Grab
				*Best = #Null
			EndIf
			
			ProcedureReturn *Best
			;}
		EndIf
		
		Best = #Sequencer_Key_Grab + 0.5
		ForEach *Channel\Marks()
			Distance = Abs(X - Sequencer_TimeToX(*GadgetData, *Channel\Marks()\Time))
			If Distance <= Best
				Best = Distance
				*Best = @*Channel\Marks()
			EndIf
		Next
	EndWith
	
	ProcedureReturn *Best
EndProcedure

Procedure.i Sequencer_SummaryAt(*GadgetData.SequencerData, X, Y, *Time.Double)
	; The row whose own diamond is under the point, its moment in *Time.
	Protected Band, *Item.Sequencer_Item, Distance.d, Best.d = #Sequencer_Key_Grab + 0.5, *Found
	Protected NewList Summary.Sequencer_Summary()
	
	With *GadgetData
		If X < #Sequencer_List_Width Or Sequencer_ItemAt(*GadgetData, Y, @Band) < 0 Or Band >= 0
			ProcedureReturn #Null
		EndIf
		
		*Item = @\Items()
		If *Item\HasRange And Y >= Sequencer_ItemTop(*GadgetData, *Item) + #Sequencer_Item_Height - #Sequencer_Range_Zone
			ProcedureReturn #Null
		EndIf
		
		Sequencer_CollectSummary(*GadgetData, *Item, Summary())
		
		ForEach Summary()
			Distance = Abs(X - Sequencer_TimeToX(*GadgetData, Summary()\Time))
			If Distance <= Best
				Best = Distance
				*Time\d = Summary()\Time
				*Found = *Item
			EndIf
		Next
	EndWith
	
	ProcedureReturn *Found
EndProcedure

Procedure Sequencer_RangeEdgeAt(*GadgetData.SequencerData, X, Y)
	; Which end of a row's range the point holds, leaving \Items() on that row.
	Protected Band, *Item.Sequencer_Item, FromX.d, ToX.d
	
	With *GadgetData
		If X < #Sequencer_List_Width Or Sequencer_ItemAt(*GadgetData, Y, @Band) < 0 Or Band >= 0
			ProcedureReturn #Sequencer_Edge_None
		EndIf
		
		*Item = @\Items()
		If Not *Item\HasRange Or Y < Sequencer_ItemTop(*GadgetData, *Item) + #Sequencer_Item_Height - #Sequencer_Range_Zone
			ProcedureReturn #Sequencer_Edge_None
		EndIf
		
		FromX = Sequencer_TimeToX(*GadgetData, *Item\RangeStart)
		ToX = Sequencer_TimeToX(*GadgetData, *Item\RangeEnd)
		
		If Abs(X - ToX) <= #Sequencer_Range_Grab And Abs(X - ToX) < Abs(X - FromX)
			ProcedureReturn #Sequencer_Edge_To
		ElseIf Abs(X - FromX) <= #Sequencer_Range_Grab
			ProcedureReturn #Sequencer_Edge_From
		ElseIf Abs(X - ToX) <= #Sequencer_Range_Grab
			ProcedureReturn #Sequencer_Edge_To
		EndIf
	EndWith
	
	ProcedureReturn #Sequencer_Edge_None
EndProcedure

Procedure.i Sequencer_SpanEndAt(*GadgetData.SequencerData, X, Y)
	; The span on a row's own band whose end the point holds, nearest first.
	Protected Band, *Item.Sequencer_Item, Distance.d, Best.d = #Sequencer_Key_Grab + 0.5, *Best
	
	With *GadgetData
		If X < #Sequencer_List_Width Or Sequencer_ItemAt(*GadgetData, Y, @Band) < 0 Or Band >= 0
			ProcedureReturn #Null
		EndIf
		
		*Item = @\Items()
		ForEach *Item\Flags()
			If *Item\Flags()\Length > 0
				Distance = Abs(X - Sequencer_TimeToX(*GadgetData, *Item\Flags()\Time + *Item\Flags()\Length))
				If Distance <= Best
					Best = Distance
					*Best = @*Item\Flags()
				EndIf
			EndIf
		Next
	EndWith
	
	ProcedureReturn *Best
EndProcedure

Procedure Sequencer_PlayRangeEdgeAt(*GadgetData.SequencerData, X, Y)
	; Which end of the play range a press on the ruler holds - not one the playhead's pennant stands on.
	Protected FromX.d, ToX.d
	
	With *GadgetData
		If \PlayTo <= \PlayFrom Or X < #Sequencer_List_Width
			ProcedureReturn #Sequencer_Edge_None
		EndIf
		If Y >= #Sequencer_Ruler_Height - #Sequencer_Player_Height And Abs(X - Sequencer_TimeToX(*GadgetData, \Playhead)) <= #Sequencer_Player_Grab
			ProcedureReturn #Sequencer_Edge_None
		EndIf
		
		FromX = Sequencer_TimeToX(*GadgetData, \PlayFrom)
		ToX = Sequencer_TimeToX(*GadgetData, \PlayTo)
		If Abs(X - ToX) <= #Sequencer_PlayRange_Grab And Abs(X - ToX) < Abs(X - FromX)
			ProcedureReturn #Sequencer_Edge_To
		ElseIf Abs(X - FromX) <= #Sequencer_PlayRange_Grab
			ProcedureReturn #Sequencer_Edge_From
		ElseIf Abs(X - ToX) <= #Sequencer_PlayRange_Grab
			ProcedureReturn #Sequencer_Edge_To
		EndIf
	EndWith
	
	ProcedureReturn #Sequencer_Edge_None
EndProcedure

;- Curves
Procedure.d Sequencer_AtLeast(Value.d, Least.d)
	If Value < Least
		ProcedureReturn Least
	EndIf
	ProcedureReturn Value
EndProcedure

Procedure.d Sequencer_NiceStep(Raw.d)
	; The first of 1, 2 or 5 times a power of ten that is at least Raw.
	Protected Unit.d
	
	If Raw <= 0
		ProcedureReturn 1
	EndIf
	Unit = Pow(10, Round(Log10(Raw), #PB_Round_Down))
	If Unit >= Raw
		ProcedureReturn Unit
	ElseIf Unit * 2 >= Raw
		ProcedureReturn Unit * 2
	ElseIf Unit * 5 >= Raw
		ProcedureReturn Unit * 5
	EndIf
	ProcedureReturn Unit * 10
EndProcedure

Procedure Sequencer_FitBands(*GadgetData.SequencerData)
	; Each band spans the curves it shows and their keys, with air above and below; a flat one is given a span of its own.
	Protected Low.d, High.d, Seen, i, Pad.d, Band, Shown
	
	With *GadgetData
		ForEach \Bands()
			Band = ListIndex(\Bands())
			Seen = #False
			Shown = #False
			ForEach \Curves()
				If \Curves()\Band = Band And Not \Curves()\Hidden
					Shown = #True
				EndIf
			Next
			ForEach \Curves()
				If \Curves()\Band <> Band Or (\Curves()\Hidden And Shown)
					Continue
				EndIf
				For i = 0 To \Curves()\Count - 1
					If Not Seen Or \Curves()\Samples(i) < Low
						Low = \Curves()\Samples(i)
					EndIf
					If Not Seen Or \Curves()\Samples(i) > High
						High = \Curves()\Samples(i)
					EndIf
					Seen = #True
				Next
				ForEach \Curves()\Points()
					If Not Seen Or \Curves()\Points()\Value < Low
						Low = \Curves()\Points()\Value
					EndIf
					If Not Seen Or \Curves()\Points()\Value > High
						High = \Curves()\Points()\Value
					EndIf
					Seen = #True
				Next
			Next
			
			If Not Seen
				Low = 0
				High = 1
			EndIf
			Pad = (High - Low) * 0.12
			If Pad < 0.0001
				Pad = Sequencer_AtLeast(Abs(High) * 0.1, 0.5)
			EndIf
			\Bands()\Low = Low - Pad
			\Bands()\High = High + Pad
		Next
		\CurveFitStale = #False
	EndWith
EndProcedure

Procedure.d Sequencer_BandHeight(*GadgetData.SequencerData)
	Protected Room.d = *GadgetData\BodyHeight
	
	If *GadgetData\VisibleHorizontalScrollBar
		Room - #Sequencer_TrackBarThickness - 4
	EndIf
	If ListSize(*GadgetData\Bands()) = 0
		ProcedureReturn Room
	EndIf
	ProcedureReturn Room / ListSize(*GadgetData\Bands())
EndProcedure

Procedure.d Sequencer_ValueToY(*GadgetData.SequencerData, Band, Value.d)
	; Gadget-local, like Sequencer_TimeToX; the top of a band is its High.
	Protected Height.d = Sequencer_BandHeight(*GadgetData), Top.d, Plot.d
	
	With *GadgetData
		If Not SelectElement(\Bands(), Band)
			ProcedureReturn #Sequencer_Ruler_Height
		EndIf
		Top = #Sequencer_Ruler_Height + Band * Height + #Sequencer_Band_Label
		Plot = Sequencer_AtLeast(Height - #Sequencer_Band_Label - #Sequencer_Band_Gap, 1)
		ProcedureReturn Top + (\Bands()\High - Value) / Sequencer_AtLeast(\Bands()\High - \Bands()\Low, 0.000001) * Plot
	EndWith
EndProcedure

Procedure.d Sequencer_YToValue(*GadgetData.SequencerData, Band, Y.d)
	Protected Height.d = Sequencer_BandHeight(*GadgetData), Top.d, Plot.d
	
	With *GadgetData
		If Not SelectElement(\Bands(), Band)
			ProcedureReturn 0
		EndIf
		Top = #Sequencer_Ruler_Height + Band * Height + #Sequencer_Band_Label
		Plot = Sequencer_AtLeast(Height - #Sequencer_Band_Label - #Sequencer_Band_Gap, 1)
		ProcedureReturn \Bands()\High - (Y - Top) / Plot * (\Bands()\High - \Bands()\Low)
	EndWith
EndProcedure

Procedure Sequencer_DataSelected(*GadgetData.SequencerData, *Data)
	ForEach *GadgetData\Selection()
		If *GadgetData\Selection()\Data = *Data
			ProcedureReturn #True
		EndIf
	Next
	ProcedureReturn #False
EndProcedure

Procedure.i Sequencer_MarkOfData(*GadgetData.SequencerData, *Data)
	With *GadgetData
		ForEach \Items()
			ForEach \Items()\Channels()
				ForEach \Items()\Channels()\Marks()
					If \Items()\Channels()\Marks()\Data = *Data
						ProcedureReturn @\Items()\Channels()\Marks()
					EndIf
				Next
			Next
		Next
	EndWith
	ProcedureReturn #Null
EndProcedure

Procedure.d Sequencer_CurvePointTime(*GadgetData.SequencerData, *Point.Sequencer_CurvePoint)
	; A drag moves every point of the key it holds along time together: the key's other axes ride with it.
	If *GadgetData\CurveDrag And *GadgetData\Action = #Sequencer_Action_CurveDrag And *Point\Data = *GadgetData\CurveDrag\Data
		ProcedureReturn *GadgetData\CurveDragTime
	EndIf
	ProcedureReturn *Point\Time
EndProcedure

Procedure.s Sequencer_Number(Value.d)
	; To the thousandth, without the zeros after it, and never "-0".
	Protected Text.s = RTrim(RTrim(StrD(Round(Value * 1000, #PB_Round_Nearest) / 1000, 3), "0"), ".")
	
	If Text = "-0"
		ProcedureReturn "0"
	EndIf
	ProcedureReturn Text
EndProcedure

Procedure.s Sequencer_CurveName(*GadgetData.SequencerData, Curve)
	With *GadgetData
		If SelectElement(\Curves(), Curve) And SelectElement(\Bands(), \Curves()\Band)
			ProcedureReturn Trim(\Bands()\Text + " " + \Curves()\Text)
		EndIf
	EndWith
	ProcedureReturn ""
EndProcedure

Procedure.i Sequencer_LegendAt(*GadgetData.SequencerData, X, Y)
	; The curve whose legend entry is under the point, -1 for none.
	Protected Height.d = Sequencer_BandHeight(*GadgetData), Top.d
	
	With *GadgetData
		ForEach \Curves()
			Top = #Sequencer_Ruler_Height + \Curves()\Band * Height
			If \Curves()\LegendWidth > 0 And Y >= Top And Y < Top + #Sequencer_Band_Label And X >= \Curves()\LegendX And X < \Curves()\LegendX + \Curves()\LegendWidth
				ProcedureReturn ListIndex(\Curves())
			EndIf
		Next
	EndWith
	ProcedureReturn -1
EndProcedure

Procedure.i Sequencer_CurveLineAt(*GadgetData.SequencerData, X, Y)
	; The shown curve whose line passes nearest the point, within reach - the one drawn last where two touch - or -1.
	Protected Time.d, i, First, Last, x1.d, y1.d, x2.d, y2.d, Length.d, Along.d, Distance.d, Best.d = #Sequencer_Curve_LineGrab + 0.5, Result = -1
	
	With *GadgetData
		Time = Sequencer_XToTime(*GadgetData, X)
		ForEach \Curves()
			If \Curves()\Hidden Or \Curves()\Count < 2 Or \Curves()\Interval <= 0
				Continue
			EndIf
			First = Max(Round((Time - \Curves()\From) / \Curves()\Interval, #PB_Round_Down) - 1, 0)
			Last = Min(First + 3, \Curves()\Count - 1)
			For i = First To Last - 1
				x1 = Sequencer_TimeToX(*GadgetData, \Curves()\From + i * \Curves()\Interval)
				y1 = Sequencer_ValueToY(*GadgetData, \Curves()\Band, \Curves()\Samples(i))
				x2 = Sequencer_TimeToX(*GadgetData, \Curves()\From + (i + 1) * \Curves()\Interval)
				y2 = Sequencer_ValueToY(*GadgetData, \Curves()\Band, \Curves()\Samples(i + 1))
				Length = Pow(x2 - x1, 2) + Pow(y2 - y1, 2)
				Along = 0
				If Length > 0
					Along = Sequencer_Clamp(((X - x1) * (x2 - x1) + (Y - y1) * (y2 - y1)) / Length, 0, 1)
				EndIf
				Distance = Sqr(Pow(X - x1 - Along * (x2 - x1), 2) + Pow(Y - y1 - Along * (y2 - y1), 2))
				If Distance <= Best
					Best = Distance
					Result = ListIndex(\Curves())
				EndIf
			Next
		Next
	EndWith
	ProcedureReturn Result
EndProcedure

Procedure.i Sequencer_CurvePointAt(*GadgetData.SequencerData, X, Y, *Curve.Integer)
	; The key nearest the point, within reach, and in *Curve the curve it sits on.
	Protected Best.d = #Sequencer_Curve_Grab + 0.5, Distance.d, *Best
	
	With *GadgetData
		ForEach \Curves()
			If \Curves()\Hidden
				Continue
			EndIf
			ForEach \Curves()\Points()
				Distance = Sqr(Pow(X - Sequencer_TimeToX(*GadgetData, \Curves()\Points()\Time), 2) + Pow(Y - Sequencer_ValueToY(*GadgetData, \Curves()\Band, \Curves()\Points()\Value), 2))
				If Distance <= Best
					Best = Distance
					*Best = @\Curves()\Points()
					*Curve\i = ListIndex(\Curves())
				EndIf
			Next
		Next
	EndWith
	ProcedureReturn *Best
EndProcedure

Procedure.i Sequencer_CurveSegmentAt(*GadgetData.SequencerData, X, Y)
	; The key starting the stretch of curve under the point - the one whose ease shapes it - or #Null off the lines and outside the keys.
	Protected Curve = Sequencer_CurveLineAt(*GadgetData, X, Y), Time.d, *Start
	
	With *GadgetData
		If Curve < 0 Or Not SelectElement(\Curves(), Curve)
			ProcedureReturn #Null
		EndIf
		Time = Sequencer_XToTime(*GadgetData, X)
		ForEach \Curves()\Points()
			If \Curves()\Points()\Time <= Time
				*Start = @\Curves()\Points()
			ElseIf *Start
				ProcedureReturn *Start
			Else
				Break
			EndIf
		Next
	EndWith
	ProcedureReturn #Null
EndProcedure

;- Selection
Procedure Sequencer_ClearSelection(*GadgetData.SequencerData)
	Protected Changed = Bool(ListSize(*GadgetData\Selection()))
	
	ForEach *GadgetData\Selection()
		*GadgetData\Selection()\Selected = #False
	Next
	ClearList(*GadgetData\Selection())
	
	ProcedureReturn Changed
EndProcedure

Procedure Sequencer_Select(*GadgetData.SequencerData, *Mark.Sequencer_Mark, Front = #False)
	; Front makes it the one a caller shows: the mark just clicked, rather than the first one ever picked.
	With *GadgetData
		If *Mark\Selected
			If Front And FirstElement(\Selection()) And \Selection() <> *Mark
				ForEach \Selection()
					If \Selection() = *Mark
						MoveElement(\Selection(), #PB_List_First)
						Break
					EndIf
				Next
				ProcedureReturn #True
			EndIf
			ProcedureReturn #False
		EndIf
		
		*Mark\Selected = #True
		If Front And FirstElement(\Selection())
			InsertElement(\Selection())
		Else
			LastElement(\Selection())
			AddElement(\Selection())
		EndIf
		\Selection() = *Mark
	EndWith
	
	ProcedureReturn #True
EndProcedure

Procedure Sequencer_Deselect(*GadgetData.SequencerData, *Mark.Sequencer_Mark)
	If Not *Mark\Selected
		ProcedureReturn #False
	EndIf
	
	*Mark\Selected = #False
	ForEach *GadgetData\Selection()
		If *GadgetData\Selection() = *Mark
			DeleteElement(*GadgetData\Selection())
			Break
		EndIf
	Next
	
	ProcedureReturn #True
EndProcedure

Procedure Sequencer_Forget(*GadgetData.SequencerData, *Mark.Sequencer_Mark)
	; A mark about to be freed: nothing may go on pointing at it.
	With *GadgetData
		Sequencer_Deselect(*GadgetData, *Mark)
		If \HoverMark = *Mark
			\HoverMark = #Null
		EndIf
		If \SoloMark = *Mark
			\SoloMark = #Null
		EndIf
	EndWith
EndProcedure

Procedure Sequencer_ForgetItem(*GadgetData.SequencerData, *Item.Sequencer_Item)
	With *GadgetData
		ForEach *Item\Flags()
			Sequencer_Forget(*GadgetData, @*Item\Flags())
		Next
		ForEach *Item\Channels()
			ForEach *Item\Channels()\Marks()
				Sequencer_Forget(*GadgetData, @*Item\Channels()\Marks())
			Next
		Next
		
		If \HoverSummary = *Item
			\HoverSummary = #Null
		EndIf
		If \HoverRange = *Item
			\HoverRange = #Null
		EndIf
		If \SoloItem = *Item
			\SoloItem = #Null
		EndIf
		If \DragItem = *Item
			\DragItem = #Null
			\Action = #Sequencer_Action_None
		EndIf
	EndWith
EndProcedure

Procedure Sequencer_SelectBox(*GadgetData.SequencerData)
	Protected Left = Min(*GadgetData\DragOriginX, *GadgetData\BoxX), Right = Max(*GadgetData\DragOriginX, *GadgetData\BoxX)
	Protected Top = Min(*GadgetData\DragOriginY, *GadgetData\BoxY), Bottom = Max(*GadgetData\DragOriginY, *GadgetData\BoxY)
	Protected *Item.Sequencer_Item, ItemTop, CY.d, MarkX.d, Changed
	Protected NewList Summary.Sequencer_Summary()
	Protected NewList *Found.Sequencer_Mark()
	
	With *GadgetData
		ForEach \Items()
			*Item = @\Items()
			ItemTop = Sequencer_ItemTop(*GadgetData, *Item)
			If ItemTop > Bottom Or ItemTop + *Item\Height < Top
				Continue
			EndIf
			
			CY = ItemTop + #Sequencer_Summary_Y
			If CY >= Top And CY <= Bottom
				ForEach *Item\Flags()
					MarkX = Sequencer_TimeToX(*GadgetData, *Item\Flags()\Time)
					If MarkX >= Left And MarkX <= Right
						Changed | Sequencer_Select(*GadgetData, @*Item\Flags())
					EndIf
				Next
				
				Sequencer_CollectSummary(*GadgetData, *Item, Summary())
				ForEach Summary()
					MarkX = Sequencer_TimeToX(*GadgetData, Summary()\Time)
					If MarkX >= Left And MarkX <= Right
						Sequencer_MarksAt(*Item, Summary()\Time, *Found())
						ForEach *Found()
							Changed | Sequencer_Select(*GadgetData, *Found())
						Next
					EndIf
				Next
			EndIf
			
			If Not *Item\Folded
				CY = ItemTop + #Sequencer_Item_Height + #Sequencer_Channel_Height * 0.5
				ForEach *Item\Channels()
					If CY >= Top And CY <= Bottom
						ForEach *Item\Channels()\Marks()
							MarkX = Sequencer_TimeToX(*GadgetData, *Item\Channels()\Marks()\Time)
							If MarkX >= Left And MarkX <= Right
								Changed | Sequencer_Select(*GadgetData, @*Item\Channels()\Marks())
							EndIf
						Next
					EndIf
					CY + #Sequencer_Channel_Height
				Next
			EndIf
		Next
	EndWith
	
	ProcedureReturn Changed
EndProcedure

;- Drawing
Procedure.s Sequencer_Fit(Text.s, Width.d)
	; Cut to Width, with an ellipsis, inside a vector drawing context.
	Protected Length
	
	If Width <= 0
		ProcedureReturn ""
	ElseIf VectorTextWidth(Text) <= Width
		ProcedureReturn Text
	EndIf
	
	Length = Len(Text)
	While Length > 0 And VectorTextWidth(Left(Text, Length) + Chr($2026)) > Width
		Length - 1
	Wend
	
	If Length = 0
		ProcedureReturn ""
	EndIf
	ProcedureReturn Left(Text, Length) + Chr($2026)
EndProcedure

Procedure Sequencer_Step(Scale.d, Spacing, Multiple)
	; The smallest step on the 1-2-5 ladder, in milliseconds, at least Spacing points wide and a multiple of Multiple.
	Protected Mantissa = 1, Decade = 1, Result = 1
	
	While Result * Scale * 0.001 < Spacing Or Result % Multiple <> 0
		Select Mantissa
			Case 1
				Mantissa = 2
			Case 2
				Mantissa = 5
			Default
				Mantissa = 1
				Decade * 10
		EndSelect
		Result = Mantissa * Decade
		
		If Result > 3600000
			Break
		EndIf
	Wend
	
	ProcedureReturn Result
EndProcedure

Procedure.s Sequencer_TimeLabel(Milliseconds)
	If Milliseconds % 1000 = 0
		ProcedureReturn Str(Milliseconds / 1000)
	ElseIf Milliseconds % 100 = 0
		ProcedureReturn StrD(Milliseconds * 0.001, 1)
	ElseIf Milliseconds % 10 = 0
		ProcedureReturn StrD(Milliseconds * 0.001, 2)
	EndIf
	ProcedureReturn StrD(Milliseconds * 0.001, 3)
EndProcedure

Procedure Sequencer_DrawDiamond(X.d, Y.d, Size.d)
	MovePathCursor(X, Y - Size)
	AddPathLine(Size, Size, #PB_Path_Relative)
	AddPathLine(- Size, Size, #PB_Path_Relative)
	AddPathLine(- Size, - Size, #PB_Path_Relative)
	ClosePath()
EndProcedure

Procedure Sequencer_DrawHatch(X.d, Y.d, Width.d, Height.d)
	; Diagonal bars over a span, in whatever colour is current.
	Protected Position.d = - Height
	
	If Width <= 0
		ProcedureReturn
	EndIf
	
	SaveVectorState()
	AddPathBox(X, Y, Width, Height)
	ClipPath()
	
	While Position < Width
		MovePathCursor(X + Position, Y)
		AddPathLine(Height, Height, #PB_Path_Relative)
		AddPathLine(#Sequencer_Hatch_Pitch, 0, #PB_Path_Relative)
		AddPathLine(- Height, - Height, #PB_Path_Relative)
		ClosePath()
		Position + #Sequencer_Hatch_Pitch * 2
	Wend
	
	FillPath()
	RestoreVectorState()
EndProcedure

Procedure Sequencer_Redraw_ListItem(*GadgetData.SequencerData, X, Y, State)
	Protected Room.d, CaptionWidth.d, ChannelY
	
	With *GadgetData
		AddPathBox(X, Y, #Sequencer_List_Width, #Sequencer_Item_Height)
		If State > #Cold
			VectorSourceColor(\ThemeData\ShadeColor[State])
			FillPath()
		ElseIf ListIndex(\Items()) % 2
			VectorSourceColor(SetAlpha(\ThemeData\WindowColor, 150))
			FillPath()
		Else
			ResetPath()
		EndIf
		
		If ListSize(\Items()\Channels())
			If \HoverFold And ListIndex(\Items()) = \HoverItem
				VectorSourceColor(\ThemeData\TextColor[#Hot])
			Else
				VectorSourceColor(SetAlpha(\ThemeData\TextColor[State], 170))
			EndIf
			DrawFold(X + #Sequencer_List_Margin, Y + (#Sequencer_Item_Height - #Sequencer_Fold_Size) * 0.5, #Sequencer_Fold_Size, \Items()\Folded)
		EndIf
		
		Room = #Sequencer_List_Width - #Sequencer_Label_Indent - #Sequencer_List_Margin
		
		If \Items()\Caption <> ""
			VectorFont(Sequencer_SmallFont)
			CaptionWidth = VectorTextWidth(\Items()\Caption)
			VectorSourceColor(SetAlpha(\ThemeData\TextColor[State], 110))
			MovePathCursor(X + #Sequencer_List_Width - #Sequencer_List_Margin - CaptionWidth, Y + (#Sequencer_Item_Height - VectorTextHeight(\Items()\Caption)) * 0.5)
			DrawVectorText(\Items()\Caption)
			Room - CaptionWidth - 6
		EndIf
		
		VectorFont(Sequencer_NameFont)
		VectorSourceColor(\ThemeData\TextColor[State])
		MovePathCursor(X + #Sequencer_Label_Indent, Y + (#Sequencer_Item_Height - VectorTextHeight("Ag")) * 0.5)
		DrawVectorText(Sequencer_Fit(\Items()\Text, Room))
		
		If Not \Items()\Folded
			VectorFont(Sequencer_Font)
			ChannelY = Y + #Sequencer_Item_Height
			
			ForEach \Items()\Channels()
				AddPathBox(X, ChannelY, #Sequencer_List_Width, #Sequencer_Channel_Height)
				VectorSourceColor(SetAlpha(\ThemeData\WindowColor, 200))
				FillPath()
				
				VectorSourceColor(SetAlpha(\ThemeData\TextColor[#Cold], 170))
				MovePathCursor(X + #Sequencer_Channel_Indent, ChannelY + (#Sequencer_Channel_Height - VectorTextHeight("Ag")) * 0.5)
				DrawVectorText(Sequencer_Fit(\Items()\Channels()\Text, #Sequencer_List_Width - #Sequencer_Channel_Indent - #Sequencer_List_Margin))
				ChannelY + #Sequencer_Channel_Height
			Next
		EndIf
		
		MovePathCursor(X, Y + \Items()\Height - 0.5)
		AddPathLine(#Sequencer_List_Width, 0, #PB_Path_Relative)
		VectorSourceColor(\ThemeData\WindowColor)
		StrokePath(1)
	EndWith
EndProcedure

Procedure Sequencer_Redraw_List(*GadgetData.SequencerData)
	Protected X, Y, Top, State
	
	With *GadgetData
		X = \OriginX
		Top = \OriginY + #Sequencer_Ruler_Height
		
		AddPathBox(X, \OriginY, #Sequencer_List_Width, #Sequencer_Ruler_Height)
		VectorSourceColor(\ThemeData\ShadeColor[#Cold])
		FillPath()
		VectorFont(Sequencer_SmallFont)
		VectorSourceColor(SetAlpha(\ThemeData\TextColor[#Cold], 120))
		MovePathCursor(X + #Sequencer_List_Margin, \OriginY + (#Sequencer_Ruler_Height - VectorTextHeight("seconds")) * 0.5)
		DrawVectorText("seconds")
		
		SaveVectorState()
		AddPathBox(X, Top, #Sequencer_List_Width, \BodyHeight)
		ClipPath(#PB_Path_Preserve)
		VectorSourceColor(\ThemeData\ShadeColor[#Cold])
		FillPath()
		
		ForEach \Items()
			Y = Top + \Items()\Y - \VScrollBar\State
			If Y + \Items()\Height < Top
				Continue
			ElseIf Y > Top + \BodyHeight
				Break
			EndIf
			
			If ListIndex(\Items()) = \State Or \Items()\Picked
				State = #Hot
			ElseIf ListIndex(\Items()) = \HoverItem
				State = #Warm
			Else
				State = #Cold
			EndIf
			
			Sequencer_Redraw_ListItem(*GadgetData, X, Y, State)
		Next
		
		RestoreVectorState()
		
		MovePathCursor(X + #Sequencer_List_Width - 1, \OriginY)
		AddPathLine(0, \Height, #PB_Path_Relative)
		VectorSourceColor(\ThemeData\WindowColor)
		StrokePath(2)
	EndWith
EndProcedure

Procedure Sequencer_Redraw_Keys(*GadgetData.SequencerData, *Channel.Sequencer_Channel, X, CY.d)
	Protected KeyX.d, Right = X + *GadgetData\BodyWidth
	
	With *GadgetData
		ForEach *Channel\Marks()
			KeyX = \OriginX + Sequencer_TimeToX(*GadgetData, Sequencer_ShownTime(*GadgetData, @*Channel\Marks()))
			If KeyX < X - #Sequencer_Key_Size Or KeyX > Right + #Sequencer_Key_Size
				Continue
			EndIf
			
			Sequencer_DrawDiamond(KeyX, CY, #Sequencer_Key_Size)
			If *Channel\Marks()\Selected
				VectorSourceColor(\ThemeData\Special3[#Warm])
			ElseIf @*Channel\Marks() = \HoverMark
				VectorSourceColor(\ThemeData\TextColor[#Hot])
			Else
				VectorSourceColor(SetAlpha(\ThemeData\TextColor[#Cold], 210))
			EndIf
			FillPath(#PB_Path_Preserve)
			VectorSourceColor(\ThemeData\WindowColor)
			StrokePath(1)
		Next
	EndWith
EndProcedure

Procedure Sequencer_Redraw_Cycles(*GadgetData.SequencerData, *Mark.Sequencer_Mark, StartX.d, EndX.d, X, Y, Height, Color)
	; A tick wherever the bar's cycle repeats; played once, a tick where it ends and the rest faint, since it holds there.
	Protected Stride.d = *Mark\Period * 0.001 * *GadgetData\Scale, TickX.d = StartX + Stride, Right = X + *GadgetData\BodyWidth
	
	If *Mark\Period <= 0 Or TickX >= EndX - 1
		ProcedureReturn
	EndIf
	
	If *Mark\Once
		VectorSourceColor(SetAlpha(*GadgetData\ThemeData\WindowColor, 120))
		Sequencer_DrawHatch(TickX, Y, EndX - 1 - TickX, Height)
	ElseIf Stride < #Sequencer_Cycle_Spacing
		ProcedureReturn
	EndIf
	
	While TickX < EndX - 1 And TickX <= Right
		If TickX >= X
			MovePathCursor(TickX, Y)
			AddPathLine(0, #Sequencer_Cycle_Tick, #PB_Path_Relative)
			MovePathCursor(TickX, Y + Height - #Sequencer_Cycle_Tick)
			AddPathLine(0, #Sequencer_Cycle_Tick, #PB_Path_Relative)
		EndIf
		If *Mark\Once
			Break
		EndIf
		TickX + Stride
	Wend
	VectorSourceColor(SetAlpha(Color, 255))
	StrokePath(1.5)
EndProcedure

Procedure Sequencer_Redraw_Bars(*GadgetData.SequencerData, List Marks.Sequencer_Mark(), X, Y, BandHeight)
	; Each mark starts a bar that runs until the next one starts, or to the end.
	Protected StartX.d, EndX.d, NextX.d, Color, Room.d, Height = BandHeight - #Sequencer_Bar_Margin * 2, Right = X + *GadgetData\BodyWidth
	Protected *Mark.Sequencer_Mark
	Protected NewList Order.Sequencer_Shown()

	With *GadgetData
		ForEach Marks()
			AddElement(Order())
			Order()\Time = Sequencer_ShownTime(*GadgetData, @Marks())
			Order()\Mark = @Marks()
		Next
		SortStructuredList(Order(), #PB_Sort_Ascending, OffsetOf(Sequencer_Shown\Time), #PB_Double)
		
		VectorFont(Sequencer_Font)
		
		ForEach Order()
			*Mark = Order()\Mark
			StartX = \OriginX + Sequencer_TimeToX(*GadgetData, Order()\Time)
			If NextElement(Order())
				EndX = \OriginX + Sequencer_TimeToX(*GadgetData, Order()\Time)
				PreviousElement(Order())
			Else
				EndX = \OriginX + Sequencer_TimeToX(*GadgetData, \Duration)
				LastElement(Order())
			EndIf
			NextX = EndX
			If *Mark\Length > 0
				If *Mark = \LengthMark And \Action = #Sequencer_Action_LengthDrag
					EndX = \OriginX + Sequencer_TimeToX(*GadgetData, Order()\Time + \DragLength)
				Else
					EndX = \OriginX + Sequencer_TimeToX(*GadgetData, Order()\Time + *Mark\Length)
				EndIf
			EndIf
			
			If EndX < X Or StartX > Right
				Continue
			EndIf
			
			Color = *Mark\Color
			If Not Color
				Color = \ThemeData\Special3[#Cold]
			EndIf
			
			AddPathRoundedBox(StartX, Y + #Sequencer_Bar_Margin, Max(EndX - StartX - 1, 2), Height, #Sequencer_Bar_Radius)
			VectorSourceColor(SetAlpha(Color, 95))
			FillPath()
			
			AddPathBox(StartX, Y + #Sequencer_Bar_Margin, #Sequencer_Bar_Strip, Height)
			VectorSourceColor(SetAlpha(Color, 255))
			FillPath()
			
			Sequencer_Redraw_Cycles(*GadgetData, *Mark, StartX, EndX, X, Y + #Sequencer_Bar_Margin, Height, Color)
			
			If *Mark\Selected Or *Mark = \HoverMark
				AddPathRoundedBox(StartX, Y + #Sequencer_Bar_Margin, Max(EndX - StartX - 1, 2), Height, #Sequencer_Bar_Radius)
				If *Mark\Selected
					VectorSourceColor(\ThemeData\Highlight)
					StrokePath(1.5)
				Else
					VectorSourceColor(SetAlpha(\ThemeData\TextColor[#Hot], 140))
					StrokePath(1)
				EndIf
			EndIf
			
			If NextX < EndX
				Room = NextX - StartX - #Sequencer_Bar_Strip - 10
			Else
				Room = EndX - StartX - #Sequencer_Bar_Strip - 10
			EndIf
			If Room > 8 And *Mark\Text <> ""
				VectorSourceColor(\ThemeData\TextColor[#Cold])
				MovePathCursor(StartX + #Sequencer_Bar_Strip + 5, Y + (BandHeight - VectorTextHeight("Ag")) * 0.5)
				DrawVectorText(Sequencer_Fit(*Mark\Text, Room))
			EndIf
		Next
	EndWith
EndProcedure

Procedure Sequencer_Redraw_Flags(*GadgetData.SequencerData, *Item.Sequencer_Item, X, Y)
	; A line where each flag sits, named beside it as far as the next one.
	Protected FlagX.d, NextX.d, Color, Right = X + *GadgetData\BodyWidth
	
	With *GadgetData
		VectorFont(Sequencer_Font)
		
		ForEach *Item\Flags()
			FlagX = \OriginX + Sequencer_TimeToX(*GadgetData, Sequencer_ShownTime(*GadgetData, @*Item\Flags()))
			
			PushListPosition(*Item\Flags())
			If NextElement(*Item\Flags())
				NextX = \OriginX + Sequencer_TimeToX(*GadgetData, Sequencer_ShownTime(*GadgetData, @*Item\Flags()))
			Else
				NextX = Right + 400
			EndIf
			PopListPosition(*Item\Flags())
			
			If FlagX > Right Or NextX < X
				Continue
			EndIf
			
			Color = *Item\Flags()\Color
			If Not Color
				Color = \ThemeData\Special2[#Cold]
			EndIf
			
			MovePathCursor(FlagX, Y + 3)
			AddPathLine(0, #Sequencer_Item_Height - 6, #PB_Path_Relative)
			VectorSourceColor(SetAlpha(Color, 255))
			If *Item\Flags()\Selected
				StrokePath(3)
			Else
				StrokePath(2)
			EndIf
			
			*Item\Flags()\Width = VectorTextWidth(Sequencer_Fit(*Item\Flags()\Text, NextX - FlagX - 10))
			
			If *Item\Flags()\Selected
				VectorSourceColor(\ThemeData\Highlight)
			ElseIf @*Item\Flags() = \HoverMark
				VectorSourceColor(\ThemeData\TextColor[#Hot])
			Else
				VectorSourceColor(SetAlpha(\ThemeData\TextColor[#Cold], 200))
			EndIf
			MovePathCursor(FlagX + 5, Y + (#Sequencer_Item_Height - VectorTextHeight("Ag")) * 0.5)
			DrawVectorText(Sequencer_Fit(*Item\Flags()\Text, NextX - FlagX - 10))
		Next
	EndWith
EndProcedure

Procedure Sequencer_Redraw_Summary(*GadgetData.SequencerData, *Item.Sequencer_Item, X, CY.d)
	Protected SummaryX.d, Right = X + *GadgetData\BodyWidth
	Protected NewList Summary.Sequencer_Summary()
	
	With *GadgetData
		Sequencer_CollectSummary(*GadgetData, *Item, Summary())
		
		ForEach Summary()
			SummaryX = \OriginX + Sequencer_TimeToX(*GadgetData, Summary()\Time)
			If SummaryX < X - #Sequencer_Summary_Size Or SummaryX > Right + #Sequencer_Summary_Size
				Continue
			EndIf
			
			Sequencer_DrawDiamond(SummaryX, CY, #Sequencer_Summary_Size)
			If Summary()\Selected
				VectorSourceColor(\ThemeData\Special3[#Warm])
			ElseIf \HoverSummary = *Item And Abs(\HoverSummaryTime - Summary()\Time) < #Sequencer_SameTime
				VectorSourceColor(\ThemeData\TextColor[#Hot])
			Else
				VectorSourceColor(SetAlpha(\ThemeData\TextColor[#Cold], 140))
			EndIf
			FillPath()
		Next
	EndWith
	
	ProcedureReturn ListSize(Summary())
EndProcedure

Procedure Sequencer_Redraw_Range(*GadgetData.SequencerData, *Item.Sequencer_Item, X, Y)
	; Hatched where the row is out of its range, and a strip along the bottom with a knob at each end to trim it by.
	Protected Start.d = *Item\RangeStart, Finish.d = *Item\RangeEnd, FromX.d, ToX.d, ZeroX.d, EndX.d, StripY.d
	
	With *GadgetData
		If \Action = #Sequencer_Action_RangeDrag And \DragItem = *Item
			Start = \DragFrom
			Finish = \DragTo
		EndIf
		
		FromX = \OriginX + Sequencer_TimeToX(*GadgetData, Start)
		ToX = \OriginX + Sequencer_TimeToX(*GadgetData, Finish)
		ZeroX = \OriginX + Sequencer_TimeToX(*GadgetData, 0)
		EndX = \OriginX + Sequencer_TimeToX(*GadgetData, \Duration)
		
		VectorSourceColor(SetAlpha(\ThemeData\WindowColor, 110))
		Sequencer_DrawHatch(ZeroX, Y, FromX - ZeroX, #Sequencer_Item_Height)
		Sequencer_DrawHatch(ToX, Y, EndX - ToX, #Sequencer_Item_Height)
		
		StripY = Y + #Sequencer_Item_Height - #Sequencer_Range_Zone * 0.5 - 1.5
		AddPathBox(FromX, StripY, Max(ToX - FromX, 1), 3)
		VectorSourceColor(SetAlpha(\ThemeData\Special3[#Cold], 80))
		FillPath()
		
		AddPathCircle(FromX, StripY + 1.5, #Sequencer_Range_Knob)
		AddPathCircle(ToX, StripY + 1.5, #Sequencer_Range_Knob)
		If \HoverRange = *Item Or \DragItem = *Item
			VectorSourceColor(\ThemeData\Special3[#Warm])
		Else
			VectorSourceColor(SetAlpha(\ThemeData\Special3[#Cold], 200))
		EndIf
		FillPath()
	EndWith
EndProcedure

Procedure Sequencer_Redraw_Ends(*GadgetData.SequencerData, Top, Height)
	; Shade what lies before zero and past the end, which nothing can be dragged into.
	Protected X = *GadgetData\OriginX + #Sequencer_List_Width, ZeroX.d, EndX.d
	
	With *GadgetData
		ZeroX = \OriginX + Sequencer_TimeToX(*GadgetData, 0)
		EndX = \OriginX + Sequencer_TimeToX(*GadgetData, \Duration)
		
		If ZeroX > X
			AddPathBox(X, Top, ZeroX - X, Height)
		EndIf
		If EndX < X + \BodyWidth
			AddPathBox(EndX, Top, X + \BodyWidth - EndX, Height)
		EndIf
		VectorSourceColor(SetAlpha(\ThemeData\WindowColor, 140))
		FillPath()
	EndWith
EndProcedure

Procedure Sequencer_Redraw_Row(*GadgetData.SequencerData, X, Y, State)
	Protected *Item.Sequencer_Item = @*GadgetData\Items(), ChannelY, Drawn, NoteX.d
	
	With *GadgetData
		AddPathBox(X, Y, \BodyWidth, #Sequencer_Item_Height)
		If State > #Cold
			VectorSourceColor(\ThemeData\ShadeColor[State])
			FillPath()
		ElseIf ListIndex(\Items()) % 2
			VectorSourceColor(SetAlpha(\ThemeData\WindowColor, 150))
			FillPath()
		Else
			ResetPath()
		EndIf
		
		If Not *Item\Folded And ListSize(*Item\Channels())
			AddPathBox(X, Y + #Sequencer_Item_Height, \BodyWidth, *Item\Height - #Sequencer_Item_Height)
			VectorSourceColor(SetAlpha(\ThemeData\WindowColor, 200))
			FillPath()
		EndIf
		
		Sequencer_Redraw_Ends(*GadgetData, Y, *Item\Height)
		
		If *Item\HasRange
			Sequencer_Redraw_Range(*GadgetData, *Item, X, Y)
		EndIf
		
		Drawn = Sequencer_Redraw_Summary(*GadgetData, *Item, X, Y + #Sequencer_Summary_Y)
		If *Item\FlagBars
			Sequencer_Redraw_Bars(*GadgetData, *Item\Flags(), X, Y, #Sequencer_Item_Height)
		Else
			Sequencer_Redraw_Flags(*GadgetData, *Item, X, Y)
		EndIf
		Drawn + ListSize(*Item\Flags())
		
		If Not Drawn And *Item\Note <> ""
			NoteX = \OriginX + Sequencer_TimeToX(*GadgetData, 0) + 4
			If NoteX < X + 8
				NoteX = X + 8
			EndIf
			VectorFont(Sequencer_Font)
			VectorSourceColor(SetAlpha(\ThemeData\TextColor[#Cold], 110))
			MovePathCursor(NoteX, Y + (#Sequencer_Item_Height - VectorTextHeight("Ag")) * 0.5)
			DrawVectorText(*Item\Note)
		EndIf
		
		If Not *Item\Folded
			ChannelY = Y + #Sequencer_Item_Height
			
			ForEach *Item\Channels()
				If *Item\Channels()\Kind = #Sequencer_Bars
					Sequencer_Redraw_Bars(*GadgetData, *Item\Channels()\Marks(), X, ChannelY, #Sequencer_Channel_Height)
				Else
					Sequencer_Redraw_Keys(*GadgetData, @*Item\Channels(), X, ChannelY + #Sequencer_Channel_Height * 0.5)
				EndIf
				
				ChannelY + #Sequencer_Channel_Height
			Next
		EndIf
		
		MovePathCursor(X, Y + *Item\Height - 0.5)
		AddPathLine(\BodyWidth, 0, #PB_Path_Relative)
		VectorSourceColor(\ThemeData\WindowColor)
		StrokePath(1)
	EndWith
EndProcedure

Procedure Sequencer_DrawTag(*GadgetData.SequencerData, X.d, Y.d, Text.s, Color)
	; Text in a box beside the point it is about, its curve's colour down its edge, kept inside the body.
	Protected Width.d, Height.d, Left.d, Top.d, BodyLeft.d, BodyTop.d, BodyRight.d
	
	With *GadgetData
		VectorFont(Sequencer_SmallFont)
		Width = VectorTextWidth(Text) + 15
		Height = VectorTextHeight(Text) + 6
		BodyLeft = \OriginX + #Sequencer_List_Width
		BodyTop = \OriginY + #Sequencer_Ruler_Height
		BodyRight = BodyLeft + \BodyWidth - #Sequencer_TrackBarThickness - 4
		Left = X + 10
		Top = Y - Height - 8
		If Left + Width > BodyRight
			Left = X - 10 - Width
		EndIf
		If Left < BodyLeft + 2
			Left = BodyLeft + 2
		EndIf
		If Top < BodyTop + 2
			Top = Y + 10
		EndIf
		
		AddPathRoundedBox(Left, Top, Width, Height, 3)
		VectorSourceColor(SetAlpha(\ThemeData\WindowColor, 235))
		FillPath()
		AddPathBox(Left + 2, Top + 3, 3, Height - 6)
		VectorSourceColor(SetAlpha(Color, 255))
		FillPath()
		VectorSourceColor(\ThemeData\TextColor[#Hot])
		MovePathCursor(Left + 9, Top + 3)
		DrawVectorText(Text)
	EndWith
EndProcedure

Procedure Sequencer_Redraw_Curves(*GadgetData.SequencerData, X, Top)
	; A band per caller's band, with its own value lines, its curves, and their keys as diamonds.
	Protected Height.d = Sequencer_BandHeight(*GadgetData), Right = X + *GadgetData\BodyWidth, BandTop.d, Value.d, Ceiling.d, Y.d, Spacing.d
	Protected i, Band, Started, PointX.d, PointY.d, Label.s, Hover, Time.d, *Point.Sequencer_CurvePoint, *Next.Sequencer_CurvePoint, Entry.d, Alpha
	
	With *GadgetData
		If \CurveFitStale And \Action <> #Sequencer_Action_CurveDrag
			Sequencer_FitBands(*GadgetData)
		EndIf
		
		Sequencer_Redraw_Ends(*GadgetData, Top, \BodyHeight)
		
		If ListSize(\Bands()) = 0
			If \CurveNote <> ""
				VectorFont(Sequencer_Font)
				VectorSourceColor(SetAlpha(\ThemeData\TextColor[#Cold], 140))
				MovePathCursor(X + 16, Top + 16)
				DrawVectorText(\CurveNote)
			EndIf
			ProcedureReturn
		EndIf
		
		ForEach \Bands()
			Band = ListIndex(\Bands())
			BandTop = Top + Band * Height
			If Band > 0
				MovePathCursor(X, BandTop + 0.5)
				AddPathLine(\BodyWidth, 0, #PB_Path_Relative)
				VectorSourceColor(\ThemeData\WindowColor)
				StrokePath(1)
			EndIf
			
			Spacing = Sequencer_NiceStep((\Bands()\High - \Bands()\Low) * #Sequencer_Grid_Spacing / Sequencer_AtLeast(Height - #Sequencer_Band_Label - #Sequencer_Band_Gap, 1))
			Value = Round(\Bands()\Low / Spacing, #PB_Round_Up) * Spacing
			Ceiling = \Bands()\High
			VectorFont(Sequencer_SmallFont)
			While Value <= Ceiling
				Y = \OriginY + Sequencer_ValueToY(*GadgetData, Band, Value)
				MovePathCursor(X, Y)
				AddPathLine(\BodyWidth, 0, #PB_Path_Relative)
				If Abs(Value) < Spacing * 0.001
					Label = "0"
					VectorSourceColor(SetAlpha(\ThemeData\TextColor[#Cold], 60))
				Else
					Label = StrD(Value, Max(0, -Round(Log10(Spacing), #PB_Round_Down)))
					VectorSourceColor(SetAlpha(\ThemeData\TextColor[#Cold], 24))
				EndIf
				StrokePath(1)
				VectorSourceColor(SetAlpha(\ThemeData\TextColor[#Cold], 120))
				MovePathCursor(X + 4, Y - VectorTextHeight("0") - 1)
				DrawVectorText(Label + \Bands()\Unit)
				Value + Spacing
			Wend
			
			VectorFont(Sequencer_Font)
			VectorSourceColor(SetAlpha(\ThemeData\TextColor[#Cold], 200))
			MovePathCursor(X + 48, BandTop + 2)
			DrawVectorText(\Bands()\Text)
			
			Entry = X + 48 + VectorTextWidth(\Bands()\Text) + 16
			ForEach \Curves()
				If \Curves()\Band <> Band
					Continue
				EndIf
				Alpha = 255 - 170 * \Curves()\Hidden
				MovePathCursor(Entry, BandTop + 2 + VectorTextHeight("X") * 0.55)
				AddPathLine(12, 0, #PB_Path_Relative)
				VectorSourceColor(SetAlpha(\Curves()\Color, Alpha))
				StrokePath(3, #PB_Path_RoundEnd)
				MovePathCursor(Entry + 16, BandTop + 2)
				DrawVectorText(\Curves()\Text)
				\Curves()\LegendX = Entry - 5 - \OriginX
				\Curves()\LegendWidth = 16 + VectorTextWidth(\Curves()\Text) + 10
				Entry + 16 + VectorTextWidth(\Curves()\Text) + 14
			Next
		Next
		
		ForEach \Curves()
			If \Curves()\Count < 2 Or \Curves()\Hidden
				Continue
			EndIf
			Started = #False
			For i = 0 To \Curves()\Count - 1
				PointX = \OriginX + Sequencer_TimeToX(*GadgetData, \Curves()\From + i * \Curves()\Interval)
				If PointX < X - 20
					Continue
				EndIf
				PointY = \OriginY + Sequencer_ValueToY(*GadgetData, \Curves()\Band, \Curves()\Samples(i))
				If Started
					AddPathLine(PointX, PointY)
				Else
					MovePathCursor(PointX, PointY)
					Started = #True
				EndIf
				If PointX > Right + 20
					Break
				EndIf
			Next
			VectorSourceColor(SetAlpha(\Curves()\Color, 230))
			StrokePath(1.5, #PB_Path_RoundCorner)
			
			ForEach \Curves()\Points()
				If Not Sequencer_DataSelected(*GadgetData, \Curves()\Points()\Data)
					Continue
				EndIf
				*Point = @\Curves()\Points()
				*Next = #Null
				PushListPosition(\Curves()\Points())
				If NextElement(\Curves()\Points())
					*Next = @\Curves()\Points()
				EndIf
				PopListPosition(\Curves()\Points())
				If Not *Next
					Continue
				EndIf
				
				Started = #False
				For i = 0 To \Curves()\Count - 1
					Time = \Curves()\From + i * \Curves()\Interval
					If Time < *Point\Time - \Curves()\Interval * 0.5 Or Time > *Next\Time + \Curves()\Interval * 0.5
						Continue
					EndIf
					PointX = \OriginX + Sequencer_TimeToX(*GadgetData, Time)
					PointY = \OriginY + Sequencer_ValueToY(*GadgetData, \Curves()\Band, \Curves()\Samples(i))
					If Started
						AddPathLine(PointX, PointY)
					Else
						MovePathCursor(PointX, PointY)
						Started = #True
					EndIf
				Next
				VectorSourceColor(SetAlpha(\Curves()\Color, 255))
				StrokePath(3.5, #PB_Path_RoundCorner | #PB_Path_RoundEnd)
			Next
		Next
		
		ForEach \Curves()
			If \Curves()\Hidden
				Continue
			EndIf
			ForEach \Curves()\Points()
				*Point = @\Curves()\Points()
				PointX = \OriginX + Sequencer_TimeToX(*GadgetData, Sequencer_CurvePointTime(*GadgetData, *Point))
				If PointX < X - #Sequencer_Curve_Point Or PointX > Right + #Sequencer_Curve_Point
					Continue
				EndIf
				If *Point = \CurveDrag And \Action = #Sequencer_Action_CurveDrag
					PointY = \OriginY + Sequencer_ValueToY(*GadgetData, \Curves()\Band, \CurveDragValue)
				Else
					PointY = \OriginY + Sequencer_ValueToY(*GadgetData, \Curves()\Band, *Point\Value)
				EndIf
				Hover = Bool(*Point = \CurveHover)
				Sequencer_DrawDiamond(PointX, PointY, #Sequencer_Curve_Point + Hover)
				If Sequencer_DataSelected(*GadgetData, *Point\Data)
					VectorSourceColor(\ThemeData\Special3[#Warm])
				ElseIf Hover
					VectorSourceColor(\ThemeData\TextColor[#Hot])
				Else
					VectorSourceColor(SetAlpha(\Curves()\Color, 255))
				EndIf
				FillPath(#PB_Path_Preserve)
				VectorSourceColor(\ThemeData\WindowColor)
				StrokePath(1)
			Next
		Next
		
		If \CurveDrag And \Action = #Sequencer_Action_CurveDrag And SelectElement(\Curves(), \CurveDragCurve) And SelectElement(\Bands(), \Curves()\Band)
			Label = Sequencer_CurveName(*GadgetData, \CurveDragCurve) + "   " + Sequencer_Number(\CurveDragValue) + \Bands()\Unit + "  at " + Sequencer_Number(\CurveDragTime) + "s"
			PointX = \OriginX + Sequencer_TimeToX(*GadgetData, \CurveDragTime)
			PointY = \OriginY + Sequencer_ValueToY(*GadgetData, \Curves()\Band, \CurveDragValue)
			Sequencer_DrawTag(*GadgetData, PointX, PointY, Label, \Curves()\Color)
		EndIf
	EndWith
EndProcedure

Procedure Sequencer_Redraw_CurveOverlay(*GadgetData.SequencerData)
	; What the pointer is over, named: a key with its value and moment, or a curve, drawn heavier; a legend entry, with what a click on it does.
	Protected Right.d, PointX.d, PointY.d, Started, i, Text.s, Top.d, *Point.Sequencer_CurvePoint
	
	With *GadgetData
		If \Action = #Sequencer_Action_CurveDrag
			ProcedureReturn
		EndIf
		Right = \OriginX + #Sequencer_List_Width + \BodyWidth
		
		If \CurveHoverCurve >= 0 And SelectElement(\Curves(), \CurveHoverCurve) And Not \Curves()\Hidden And SelectElement(\Bands(), \Curves()\Band)
			If \CurveHover
				*Point = \CurveHover
				PointX = \OriginX + Sequencer_TimeToX(*GadgetData, *Point\Time)
				PointY = \OriginY + Sequencer_ValueToY(*GadgetData, \Curves()\Band, *Point\Value)
				Text = "   " + Sequencer_Number(*Point\Value) + \Bands()\Unit + "  at " + Sequencer_Number(*Point\Time) + "s"
			Else
				Started = #False
				For i = 0 To \Curves()\Count - 1
					PointX = \OriginX + Sequencer_TimeToX(*GadgetData, \Curves()\From + i * \Curves()\Interval)
					If PointX < \OriginX + #Sequencer_List_Width - 20
						Continue
					EndIf
					PointY = \OriginY + Sequencer_ValueToY(*GadgetData, \Curves()\Band, \Curves()\Samples(i))
					If Started
						AddPathLine(PointX, PointY)
					Else
						MovePathCursor(PointX, PointY)
						Started = #True
					EndIf
					If PointX > Right + 20
						Break
					EndIf
				Next
				VectorSourceColor(SetAlpha(\Curves()\Color, 255))
				StrokePath(3, #PB_Path_RoundCorner)
				PointX = \OriginX + \CurveHoverX
				PointY = \OriginY + \CurveHoverY
				Text = ""
			EndIf
			Sequencer_DrawTag(*GadgetData, PointX, PointY, Sequencer_CurveName(*GadgetData, \CurveHoverCurve) + Text, \Curves()\Color)
		EndIf
		
		If \LegendHover >= 0 And SelectElement(\Curves(), \LegendHover)
			Top = \OriginY + #Sequencer_Ruler_Height + \Curves()\Band * Sequencer_BandHeight(*GadgetData)
			AddPathRoundedBox(\OriginX + \Curves()\LegendX, Top + 1, \Curves()\LegendWidth, #Sequencer_Band_Label - 1, 3)
			VectorSourceColor(SetAlpha(\ThemeData\TextColor[#Hot], 90))
			StrokePath(1)
			If \Curves()\Hidden
				Text = "Show "
			Else
				Text = "Hide "
			EndIf
			PointX = \OriginX + \Curves()\LegendX + \Curves()\LegendWidth
			Sequencer_DrawTag(*GadgetData, PointX, Top + #Sequencer_Band_Label, Text + Sequencer_CurveName(*GadgetData, \LegendHover), \Curves()\Color)
		EndIf
	EndWith
EndProcedure

Procedure Sequencer_Redraw_BodyContent(*GadgetData.SequencerData)
	; Everything the body shows that is not an overlay: into the cache from Sequencer_Redraw_BodyCache, or straight onto the canvas when the cache cannot be trusted
	Protected X, Y, Top, State
	
	With *GadgetData
		X = \OriginX + #Sequencer_List_Width
		Top = \OriginY + #Sequencer_Ruler_Height
		
		AddPathBox(X, Top, \BodyWidth, \BodyHeight)
		ClipPath(#PB_Path_Preserve)
		VectorSourceColor(\ThemeData\ShadeColor[#Cold])
		FillPath()
		
		If \CurveMode
			Sequencer_Redraw_Curves(*GadgetData, X, Top)
			ProcedureReturn
		EndIf
		
		ForEach \Items()
			Y = Top + \Items()\Y - \VScrollBar\State
			If Y + \Items()\Height < Top
				Continue
			ElseIf Y > Top + \BodyHeight
				Break
			EndIf
			
			If ListIndex(\Items()) = \State Or \Items()\Picked
				State = #Hot
			ElseIf ListIndex(\Items()) = \HoverItem
				State = #Warm
			Else
				State = #Cold
			EndIf
			
			Sequencer_Redraw_Row(*GadgetData, X, Y, State)
		Next
		
		Y = Top + \InternalHeight - \VScrollBar\State
		If Y < Top + \BodyHeight
			Sequencer_Redraw_Ends(*GadgetData, Y, Top + \BodyHeight - Y)
		EndIf
	EndWith
EndProcedure

Procedure Sequencer_Redraw_BodyCache(*GadgetData.SequencerData)
	; Paints the body into its own image, outside the canvas context (vector contexts do not nest), so a playhead move can blit it
	Protected Scale.d = CanvasScale(*GadgetData\Gadget)
	
	With *GadgetData
		If \BodyWidth < 1 Or \BodyHeight < 1
			ProcedureReturn
		EndIf
		If \BodyCache
			If ImageWidth(\BodyCache) <> Int(\BodyWidth * Scale) Or ImageHeight(\BodyCache) <> Int(\BodyHeight * Scale)
				FreeImage(\BodyCache)
				\BodyCache = 0
			EndIf
		EndIf
		If Not \BodyCache
			\BodyCache = CreateImage(#PB_Any, \BodyWidth * Scale, \BodyHeight * Scale, 24)
		EndIf
		
		If \BodyCache
			If StartVectorDrawing(ImageVectorOutput(\BodyCache))
				ScaleCoordinates(Scale, Scale)
				TranslateCoordinates(-(\OriginX + #Sequencer_List_Width), -(\OriginY + #Sequencer_Ruler_Height))	; the painters think in canvas coordinates
				Sequencer_Redraw_BodyContent(*GadgetData)
				StopVectorDrawing()
				\BodyCacheValid = #True
			EndIf
		EndIf
	EndWith
EndProcedure

Procedure Sequencer_Redraw_Player(*GadgetData.SequencerData, Head)
	; Head draws the pennant in the ruler, otherwise the line down the body.
	Protected X.d
	
	With *GadgetData
		X = \OriginX + Sequencer_TimeToX(*GadgetData, \Playhead)
		If X < \OriginX + #Sequencer_List_Width - #Sequencer_Player_Width Or X > \OriginX + #Sequencer_List_Width + \BodyWidth + #Sequencer_Player_Width
			ProcedureReturn
		EndIf
		
		If Head
			MovePathCursor(X - #Sequencer_Player_Width * 0.5, \OriginY + #Sequencer_Ruler_Height - #Sequencer_Player_Height)
			AddPathLine(#Sequencer_Player_Width, 0, #PB_Path_Relative)
			AddPathLine(0, #Sequencer_Player_Height - 5, #PB_Path_Relative)
			AddPathLine(- #Sequencer_Player_Width * 0.5, 5, #PB_Path_Relative)
			AddPathLine(- #Sequencer_Player_Width * 0.5, -5, #PB_Path_Relative)
			ClosePath()
			VectorSourceColor(\ThemeData\Special1[#Cold])
			FillPath()
		Else
			MovePathCursor(X, \OriginY + #Sequencer_Ruler_Height)
			AddPathLine(0, \BodyHeight, #PB_Path_Relative)
			VectorSourceColor(\ThemeData\Special1[#Cold])
			StrokePath(1.5)
		EndIf
	EndWith
EndProcedure

Procedure.i Sequencer_PlayRangeNow(*GadgetData.SequencerData, *From.Double, *Finish.Double)
	; The play range as drawn: the one in hand while it is dragged or swept, else the one set. #False for none.
	With *GadgetData
		If \Action = #Sequencer_Action_PlayRangeDrag Or \Action = #Sequencer_Action_PlayRangeSweep
			*From\d = \DragFrom
			*Finish\d = \DragTo
		Else
			*From\d = \PlayFrom
			*Finish\d = \PlayTo
		EndIf
		ProcedureReturn Bool(*Finish\d > *From\d)
	EndWith
EndProcedure

Procedure Sequencer_Redraw_PlayRange(*GadgetData.SequencerData, Top, Height, Ruler)
	; Dims what lies outside the play range; on the ruler, tints the range and brackets its ends, brighter while it loops.
	Protected From.Double, Finish.Double, X = *GadgetData\OriginX + #Sequencer_List_Width, FromX.d, ToX.d, Foot.d = #Sequencer_PlayRange_Foot, Alpha
	
	With *GadgetData
		If Not Sequencer_PlayRangeNow(*GadgetData, @From, @Finish)
			ProcedureReturn
		EndIf
		
		FromX = \OriginX + Sequencer_TimeToX(*GadgetData, From\d)
		ToX = \OriginX + Sequencer_TimeToX(*GadgetData, Finish\d)
		If FromX > X
			AddPathBox(X, Top, FromX - X, Height)
		EndIf
		If ToX < X + \BodyWidth
			AddPathBox(ToX, Top, X + \BodyWidth - ToX, Height)
		EndIf
		VectorSourceColor(SetAlpha(\ThemeData\WindowColor, 110))
		FillPath()
		
		If Ruler
			Alpha = 110 + 110 * \Looping
			AddPathBox(FromX, Top, ToX - FromX, Height)
			VectorSourceColor(SetAlpha(\ThemeData\Highlight, Alpha / 5))
			FillPath()
			MovePathCursor(FromX + Foot, Top + #Sequencer_PlayRange_Top)
			AddPathLine(FromX + 1, Top + #Sequencer_PlayRange_Top)
			AddPathLine(FromX + 1, Top + Height - 1)
			AddPathLine(FromX + Foot, Top + Height - 1)
			MovePathCursor(ToX - Foot, Top + #Sequencer_PlayRange_Top)
			AddPathLine(ToX - 1, Top + #Sequencer_PlayRange_Top)
			AddPathLine(ToX - 1, Top + Height - 1)
			AddPathLine(ToX - Foot, Top + Height - 1)
			VectorSourceColor(SetAlpha(\ThemeData\Highlight, Alpha))
			StrokePath(2)
		EndIf
	EndWith
EndProcedure

Procedure Sequencer_Redraw_Ruler(*GadgetData.SequencerData)
	Protected X, Minor, Major, Time.q, Stop.q, TickX.d, Label.s
	
	With *GadgetData
		X = \OriginX + #Sequencer_List_Width
		
		SaveVectorState()
		AddPathBox(X, \OriginY, \BodyWidth, #Sequencer_Ruler_Height)
		ClipPath(#PB_Path_Preserve)
		VectorSourceColor(\ThemeData\ShadeColor[#Cold])
		FillPath()
		Sequencer_Redraw_Ends(*GadgetData, \OriginY, #Sequencer_Ruler_Height)
		Sequencer_Redraw_PlayRange(*GadgetData, \OriginY, #Sequencer_Ruler_Height - 2, #True)
		
		Minor = Sequencer_Step(\Scale, #Sequencer_Ruler_MinSpacing, 1)
		Major = Sequencer_Step(\Scale, #Sequencer_Ruler_LabelSpacing, Minor)
		
		Stop = Round(Sequencer_XToTime(*GadgetData, #Sequencer_List_Width + \BodyWidth) * 1000, #PB_Round_Up)
		If Stop > Round(\Duration * 1000, #PB_Round_Down)
			Stop = Round(\Duration * 1000, #PB_Round_Down)
		EndIf
		
		Time = Round(Sequencer_XToTime(*GadgetData, #Sequencer_List_Width) * 1000, #PB_Round_Down)
		If Time < 0
			Time = 0
		EndIf
		Time - Time % Minor
		
		While Time <= Stop
			TickX = \OriginX + Sequencer_TimeToX(*GadgetData, Time * 0.001)
			MovePathCursor(TickX, \OriginY + #Sequencer_Ruler_Height)
			If Time % Major
				AddPathLine(0, - #Sequencer_Ruler_MinorTick, #PB_Path_Relative)
			Else
				AddPathLine(0, - #Sequencer_Ruler_MajorTick, #PB_Path_Relative)
			EndIf
			Time + Minor
		Wend
		VectorSourceColor(SetAlpha(\ThemeData\TextColor[#Cold], 130))
		StrokePath(1)
		
		VectorFont(Sequencer_SmallFont)
		VectorSourceColor(SetAlpha(\ThemeData\TextColor[#Cold], 190))
		Time = Round(Sequencer_XToTime(*GadgetData, #Sequencer_List_Width) * 1000, #PB_Round_Down)
		If Time < 0
			Time = 0
		EndIf
		Time - Time % Major
		
		While Time <= Stop
			Label = Sequencer_TimeLabel(Time)
			MovePathCursor(\OriginX + Sequencer_TimeToX(*GadgetData, Time * 0.001) - VectorTextWidth(Label) * 0.5, \OriginY + 3)
			DrawVectorText(Label)
			Time + Major
		Wend
		
		Sequencer_Redraw_Player(*GadgetData, #True)
		RestoreVectorState()
		
		MovePathCursor(X, \OriginY + #Sequencer_Ruler_Height - 1)
		AddPathLine(\BodyWidth, 0, #PB_Path_Relative)
		VectorSourceColor(\ThemeData\WindowColor)
		StrokePath(2)
	EndWith
EndProcedure

Procedure Sequencer_Redraw_Body(*GadgetData.SequencerData)
	Protected X, Top
	
	With *GadgetData
		X = \OriginX + #Sequencer_List_Width
		Top = \OriginY + #Sequencer_Ruler_Height
		
		SaveVectorState()
		AddPathBox(X, Top, \BodyWidth, \BodyHeight)
		ClipPath()
		
		If \InDraw And \BodyCacheValid And \BodyCache
			MovePathCursor(X, Top)
			DrawVectorImage(ImageID(\BodyCache), 255, \BodyWidth, \BodyHeight)
		Else
			Sequencer_Redraw_BodyContent(*GadgetData)	; a bare RedrawObject(), or no cache yet: paint direct, and the next Sequencer_Draw rebuilds the cache
			\BodyCacheValid = #False
		EndIf
		Sequencer_Redraw_PlayRange(*GadgetData, Top, \BodyHeight, #False)
		
		If \Action = #Sequencer_Action_BoxDrag
			AddPathBox(\OriginX + Min(\DragOriginX, \BoxX), \OriginY + Min(\DragOriginY, \BoxY), Abs(\BoxX - \DragOriginX), Abs(\BoxY - \DragOriginY))
			VectorSourceColor(SetAlpha(\ThemeData\Highlight, 30))
			FillPath(#PB_Path_Preserve)
			VectorSourceColor(SetAlpha(\ThemeData\Highlight, 160))
			StrokePath(1)
		EndIf
		
		Sequencer_Redraw_Player(*GadgetData, #False)
		
		If \CurveMode
			Sequencer_Redraw_CurveOverlay(*GadgetData)
		EndIf
		
		If \VisibleVerticalScrollBar
			\VScrollBar\Redraw(\VScrollBar)
		EndIf
		
		If \VisibleHorizontalScrollBar
			\HScrollBar\Redraw(\HScrollBar)
		EndIf
		
		RestoreVectorState()
	EndWith
EndProcedure

Procedure Sequencer_Redraw(*GadgetData.SequencerData)
	With *GadgetData
		If Not \InDraw Or Not (\RedrawAll Or \RedrawList Or \RedrawRuler Or \RedrawBody Or \RedrawOverlay)
			\RedrawAll = #True					; a bare RedrawObject() - SetGadgetColor, Freeze, ... - has just filled all of it
		EndIf
		
		If \Border
			AddPathRoundedBox(\OriginX + 1, \OriginY + 1, \Width - 2, \Height - 2, \ThemeData\CornerRadius, \CornerType)
			VectorSourceColor(\ThemeData\LineColor[#Cold])
			StrokePath(2, #PB_Path_Preserve)
		Else
			AddPathRoundedBox(\OriginX, \OriginY, \Width, \Height, \ThemeData\CornerRadius, \CornerType)
		EndIf
		
		If \RedrawAll
			\RedrawAll = #False
			\RedrawList = #True
			\RedrawRuler = #True
			\RedrawBody = #True
			VectorSourceColor(\ThemeData\ShadeColor[#Cold])
			FillPath(#PB_Path_Preserve)
		EndIf
		
		ClipPath()
		
		If \RedrawList
			SaveVectorState()
			Sequencer_Redraw_List(*GadgetData)
			RestoreVectorState()
			\RedrawList = #False
		EndIf
		
		If \RedrawRuler
			SaveVectorState()
			Sequencer_Redraw_Ruler(*GadgetData)
			RestoreVectorState()
			\RedrawRuler = #False
		EndIf
		
		If \RedrawBody Or \RedrawOverlay
			SaveVectorState()
			Sequencer_Redraw_Body(*GadgetData)
			RestoreVectorState()
			\RedrawBody = #False
			\RedrawOverlay = #False
		EndIf
	EndWith
EndProcedure

Procedure Sequencer_Draw(*GadgetData.SequencerData)
	; Every path that dirties a flag ends here, so none of them repeat the drawing dance.
	With *GadgetData
		If \Freeze Or \Width <= 0 Or \Height <= 0
			ProcedureReturn
		ElseIf Not (\RedrawAll Or \RedrawList Or \RedrawRuler Or \RedrawBody Or \RedrawOverlay)
			ProcedureReturn
		EndIf
		
		If \RedrawAll Or \RedrawBody Or Not \BodyCacheValid
			Sequencer_Redraw_BodyCache(*GadgetData)
		EndIf
		
		\InDraw = #True
		StartCanvasVectorDrawing(\Gadget)
		Sequencer_Redraw(*GadgetData)
		StopVectorDrawing()
		\InDraw = #False
	EndWith
EndProcedure

;- Focus
Procedure Sequencer_VerticalFocus(*GadgetData.SequencerData)
	With *GadgetData
		If \State >= 0 And SelectElement(\Items(), \State)
			If \Items()\Y < \VScrollBar\State
				ScrollBar_SetState_Meta(\VScrollBar, \Items()\Y)
			ElseIf \Items()\Y + #Sequencer_Item_Height > \VScrollBar\State + \BodyHeight
				ScrollBar_SetState_Meta(\VScrollBar, \Items()\Y + #Sequencer_Item_Height - \BodyHeight)
			EndIf
		EndIf
	EndWith
EndProcedure

Procedure Sequencer_HorizontalFocus(*GadgetData.SequencerData, Time.d)
	; Pages the view along when the playhead leaves it, so playback is never followed off screen.
	Protected X.d
	
	With *GadgetData
		If Not \VisibleHorizontalScrollBar
			ProcedureReturn #False
		EndIf
		
		X = Sequencer_TimeToX(*GadgetData, Time)
		If X < #Sequencer_List_Width Or X > #Sequencer_List_Width + \BodyWidth - #Sequencer_Pad
			ScrollBar_SetState_Meta(\HScrollBar, Round(Time * 1000 - \HScrollBar\PageLength * 0.1, #PB_Round_Nearest))
			ProcedureReturn #True
		EndIf
	EndWith
	
	ProcedureReturn #False
EndProcedure

;- Interaction
Procedure Sequencer_SetRow(*GadgetData.SequencerData, Item)
	With *GadgetData
		If Item <> \State
			\State = Item
			\RedrawList = #True
			\RedrawBody = #True
			PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #PB_EventType_Change)
		EndIf
	EndWith
EndProcedure

Procedure Sequencer_Pick(*GadgetData.SequencerData, Item, Add)
	; A click on a row rather than on anything in it: the row becomes current, and the marks let go unless the click adds.
	Protected Unpicked
	
	If Not Add And Sequencer_ClearSelection(*GadgetData)
		*GadgetData\RedrawBody = #True
		PostEvent(#PB_Event_Gadget, *GadgetData\ParentWindow, *GadgetData\Gadget, #EventType_SequencerSelect)
	EndIf
	If Not Add
		ForEach *GadgetData\Items()
			If *GadgetData\Items()\Picked
				*GadgetData\Items()\Picked = #False
				Unpicked = #True
			EndIf
		Next
		If Unpicked
			*GadgetData\RedrawList = #True
			*GadgetData\RedrawBody = #True
			PostEvent(#PB_Event_Gadget, *GadgetData\ParentWindow, *GadgetData\Gadget, #EventType_SequencerRows)
		EndIf
	EndIf
	
	Sequencer_SetRow(*GadgetData, Item)
EndProcedure

Procedure Sequencer_TogglePicked(*GadgetData.SequencerData, Item)
	; Ctrl+click on a name: that row joins the current one, or leaves - the current row itself stays.
	With *GadgetData
		If Item < 0 Or Item = \State Or SelectElement(\Items(), Item) = 0
			ProcedureReturn
		EndIf
		If \State < 0
			Sequencer_SetRow(*GadgetData, Item)
			ProcedureReturn
		EndIf
		\Items()\Picked = Bool(Not \Items()\Picked)
		\RedrawList = #True
		\RedrawBody = #True
		PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_SequencerRows)
	EndWith
EndProcedure

Procedure Sequencer_MovePlayhead(*GadgetData.SequencerData, Time.d)
	With *GadgetData
		Time = Sequencer_Clamp(Sequencer_Snap(*GadgetData, Time), 0, \Duration)
		If Time <> \Playhead
			\Playhead = Time
			\RedrawRuler = #True
			\RedrawOverlay = #True
			PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_SequencerPlayhead, Round(Time * 1000, #PB_Round_Nearest))
		EndIf
	EndWith
EndProcedure

Procedure Sequencer_CancelAction(*GadgetData.SequencerData)
	With *GadgetData
		\Action = #Sequencer_Action_None
		\DragDelta = 0
		\DragItem = #Null
		\CurveDrag = #Null
		\SoloMark = #Null
		\SoloItem = #Null
		\LengthMark = #Null
		\RedrawBody = #True
		\RedrawRuler = #True
	EndWith
EndProcedure

Procedure Sequencer_Press(*GadgetData.SequencerData, X, Y)
	Protected *Mark.Sequencer_Mark, *Item.Sequencer_Item, Edge, Time.d, Add, Changed, All, Any
	Protected NewList *Found.Sequencer_Mark()
	
	With *GadgetData
		Add = Bool(\OriginalVT\GetGadgetAttribute(\this, #PB_Canvas_Modifiers) & (#Modifier_Shortcut | #PB_Canvas_Shift))
		\DragOriginX = X
		\DragOriginY = Y
		\DragDelta = 0
		\SoloMark = #Null
		\SoloItem = #Null
		
		Edge = Sequencer_RangeEdgeAt(*GadgetData, X, Y)
		If Edge ;{ An end of a row's range
			*Item = @\Items()
			\Action = #Sequencer_Action_RangeDrag
			\DragItem = *Item
			\DragEdge = Edge
			\DragFrom = *Item\RangeStart
			\DragTo = *Item\RangeEnd
			Sequencer_Pick(*GadgetData, ListIndex(\Items()), #False)
			ProcedureReturn
			;}
		EndIf
		
		*Mark = Sequencer_SpanEndAt(*GadgetData, X, Y)
		If *Mark ;{ The end of a span
			If Not *Mark\Selected
				Changed = Sequencer_ClearSelection(*GadgetData)
				Changed | Sequencer_Select(*GadgetData, *Mark, #True)
			EndIf
			Sequencer_SetRow(*GadgetData, Sequencer_IndexOf(*GadgetData, *Mark\Item))
			If Changed
				PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_SequencerSelect)
			EndIf
			\Action = #Sequencer_Action_LengthDrag
			\LengthMark = *Mark
			\DragLength = *Mark\Length
			\RedrawBody = #True
			ProcedureReturn
			;}
		EndIf
		
		*Mark = Sequencer_MarkAt(*GadgetData, X, Y)
		If *Mark ;{
			If Add
				If *Mark\Selected
					Changed = Sequencer_Deselect(*GadgetData, *Mark)
				Else
					Changed = Sequencer_Select(*GadgetData, *Mark, #True)
				EndIf
			ElseIf *Mark\Selected
				\SoloMark = *Mark
				Changed = Sequencer_Select(*GadgetData, *Mark, #True)
			Else
				Changed = Sequencer_ClearSelection(*GadgetData)
				Changed | Sequencer_Select(*GadgetData, *Mark, #True)
			EndIf
			
			Sequencer_SetRow(*GadgetData, Sequencer_IndexOf(*GadgetData, *Mark\Item))
			If Changed
				PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_SequencerSelect)
			EndIf
			
			If *Mark\Selected
				\Action = #Sequencer_Action_MarkInit
				\DragTime = Sequencer_XToTime(*GadgetData, X)
				\GrabTime = *Mark\Time
			EndIf
			\RedrawBody = #True
			ProcedureReturn
			;}
		EndIf
		
		*Item = Sequencer_SummaryAt(*GadgetData, X, Y, @Time)
		If *Item ;{ A row's own diamond stands for every mark of the row at that moment
			Sequencer_MarksAt(*Item, Time, *Found())
			All = #True
			ForEach *Found()
				If Not *Found()\Selected
					All = #False
					Break
				EndIf
			Next
			
			If Add And All
				ForEach *Found()
					Changed | Sequencer_Deselect(*GadgetData, *Found())
				Next
			ElseIf Add
				ForEach *Found()
					Changed | Sequencer_Select(*GadgetData, *Found())
				Next
			ElseIf All
				\SoloItem = *Item
				\SoloTime = Time
			Else
				Changed = Sequencer_ClearSelection(*GadgetData)
				ForEach *Found()
					Changed | Sequencer_Select(*GadgetData, *Found())
				Next
			EndIf
			
			Sequencer_SetRow(*GadgetData, Sequencer_IndexOf(*GadgetData, *Item))
			If Changed
				PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_SequencerSelect)
			EndIf
			
			ForEach *Found()
				Any | *Found()\Selected
			Next
			If Any
				\Action = #Sequencer_Action_MarkInit
				\DragTime = Sequencer_XToTime(*GadgetData, X)
				\GrabTime = Time
			EndIf
			\RedrawBody = #True
			ProcedureReturn
			;}
		EndIf
		
		\Action = #Sequencer_Action_BoxInit
		\BoxAdd = Add
		\BoxX = X
		\BoxY = Y
	EndWith
EndProcedure

Procedure Sequencer_CurvePress(*GadgetData.SequencerData, X, Y)
	; A legend entry hides or shows its curve; a key on a curve picks its mark, and may be dragged; a stretch of curve picks the key that starts it; bare body lets go.
	Protected *Point.Sequencer_CurvePoint, Curve = -1, *Mark.Sequencer_Mark, Changed, Legend
	
	With *GadgetData
		\DragOriginX = X
		\DragOriginY = Y
		
		Legend = Sequencer_LegendAt(*GadgetData, X, Y)
		If Legend >= 0 And SelectElement(\Curves(), Legend) And SelectElement(\Bands(), \Curves()\Band)
			\Curves()\Hidden = Bool(Not \Curves()\Hidden)
			If \Curves()\Hidden
				\CurveHidden(\Bands()\Text + "/" + \Curves()\Text) = #True
			Else
				DeleteMapElement(\CurveHidden(), \Bands()\Text + "/" + \Curves()\Text)
			EndIf
			\CurveHover = #Null
			\CurveHoverCurve = -1
			\CurveFitStale = #True
			\RedrawBody = #True
			ProcedureReturn
		EndIf
		
		*Point = Sequencer_CurvePointAt(*GadgetData, X, Y, @Curve)
		If Not *Point
			Curve = -1
			*Point = Sequencer_CurveSegmentAt(*GadgetData, X, Y)
		EndIf
		If *Point
			*Mark = Sequencer_MarkOfData(*GadgetData, *Point\Data)
		EndIf
		
		If *Mark
			If Not (*Mark\Selected And ListSize(\Selection()) = 1)
				Sequencer_ClearSelection(*GadgetData)
				Sequencer_Select(*GadgetData, *Mark, #True)
				Changed = #True
			EndIf
			Sequencer_SetRow(*GadgetData, Sequencer_IndexOf(*GadgetData, *Mark\Item))
		Else
			Changed = Sequencer_ClearSelection(*GadgetData)
		EndIf
		If Changed
			PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_SequencerSelect)
		EndIf
		
		If *Mark And Curve >= 0
			\Action = #Sequencer_Action_CurveInit
			\CurveDrag = *Point
			\CurveDragCurve = Curve
			\CurveDragTime = *Point\Time
			\CurveDragValue = *Point\Value
		EndIf
		\RedrawBody = #True
	EndWith
EndProcedure

Procedure Sequencer_Handle_Action(*GadgetData.SequencerData, X, Y)
	Protected Cursor = #PB_Cursor_Default, Time.d, Delta.d, Lowest.d, Highest.d, Least.d
	
	With *GadgetData
		Select \Action
			Case #Sequencer_Action_PlayheadDrag ;{
				Sequencer_MovePlayhead(*GadgetData, Sequencer_XToTime(*GadgetData, X))
				Cursor = #PB_Cursor_LeftRight
				;}
			Case #Sequencer_Action_MarkInit, #Sequencer_Action_MarkDrag ;{
				If \Action = #Sequencer_Action_MarkInit
					If Abs(X - \DragOriginX) <= #Sequencer_Drag_Distance
						ProcedureReturn Cursor
					EndIf
					\Action = #Sequencer_Action_MarkDrag
					\SoloMark = #Null
					\SoloItem = #Null
				EndIf
				
				Lowest = \Duration
				Highest = 0
				ForEach \Selection()
					If \Selection()\Time < Lowest
						Lowest = \Selection()\Time
					EndIf
					If \Selection()\Time > Highest
						Highest = \Selection()\Time
					EndIf
				Next
				
				Time = Sequencer_XToTime(*GadgetData, X)
				Delta = Sequencer_Snap(*GadgetData, \GrabTime + Time - \DragTime) - \GrabTime
				Delta = Sequencer_Clamp(Delta, - Sequencer_Clamp(Lowest, 0, \Duration), Sequencer_Clamp(\Duration - Highest, 0, \Duration))	; stopped at either end, never pulled in from past it
				
				If Delta <> \DragDelta
					\DragDelta = Delta
					\RedrawBody = #True
				EndIf
				Cursor = #PB_Cursor_LeftRight
				;}
			Case #Sequencer_Action_RangeDrag ;{
				Time = Sequencer_Snap(*GadgetData, Sequencer_XToTime(*GadgetData, X))
				If \FrameRate > 0
					Least = 1.0 / \FrameRate
				Else
					Least = 0.01
				EndIf
				
				If \DragEdge = #Sequencer_Edge_From
					\DragFrom = Sequencer_Clamp(Time, 0, \DragTo - Least)
				Else
					\DragTo = Sequencer_Clamp(Time, \DragFrom + Least, \Duration)
				EndIf
				\RedrawBody = #True
				Cursor = #PB_Cursor_LeftRight
				;}
			Case #Sequencer_Action_LengthDrag ;{
				If \FrameRate > 0
					Least = 1.0 / \FrameRate
				Else
					Least = 0.01
				EndIf
				Time = Sequencer_Snap(*GadgetData, Sequencer_XToTime(*GadgetData, X)) - \LengthMark\Time
				Highest = \Duration - \LengthMark\Time
				If Highest < Least
					Highest = Least
				EndIf
				\DragLength = Sequencer_Clamp(Time, Least, Highest)
				\RedrawBody = #True
				Cursor = #PB_Cursor_LeftRight
				;}
			Case #Sequencer_Action_PlayRangeDrag, #Sequencer_Action_PlayRangeSweep ;{
				Time = Sequencer_Clamp(Sequencer_Snap(*GadgetData, Sequencer_XToTime(*GadgetData, X)), 0, \Duration)
				If \Action = #Sequencer_Action_PlayRangeSweep
					If Abs(X - \DragOriginX) > #Sequencer_Drag_Distance
						If Time < \PlayAnchor
							\DragFrom = Time
							\DragTo = \PlayAnchor
						Else
							\DragFrom = \PlayAnchor
							\DragTo = Time
						EndIf
					EndIf
				Else
					If \FrameRate > 0
						Least = 1.0 / \FrameRate
					Else
						Least = 0.01
					EndIf
					If \DragEdge = #Sequencer_Edge_From
						\DragFrom = Sequencer_Clamp(Time, 0, \DragTo - Least)
					Else
						\DragTo = Sequencer_Clamp(Time, \DragFrom + Least, \Duration)
					EndIf
				EndIf
				\RedrawRuler = #True
				\RedrawOverlay = #True
				Cursor = #PB_Cursor_LeftRight
				;}
			Case #Sequencer_Action_CurveInit, #Sequencer_Action_CurveDrag ;{
				If \Action = #Sequencer_Action_CurveInit
					If Abs(X - \DragOriginX) <= #Sequencer_Drag_Distance And Abs(Y - \DragOriginY) <= #Sequencer_Drag_Distance
						ProcedureReturn Cursor
					EndIf
					\Action = #Sequencer_Action_CurveDrag
				EndIf
				
				If \CurveDrag And SelectElement(\Curves(), \CurveDragCurve)
					\CurveDragTime = Sequencer_Clamp(Sequencer_Snap(*GadgetData, \CurveDrag\Time + Sequencer_XToTime(*GadgetData, X) - Sequencer_XToTime(*GadgetData, \DragOriginX)), 0, \Duration)
					\CurveDragValue = \CurveDrag\Value + Sequencer_YToValue(*GadgetData, \Curves()\Band, Y) - Sequencer_YToValue(*GadgetData, \Curves()\Band, \DragOriginY)
					If \OriginalVT\GetGadgetAttribute(\this, #PB_Canvas_Modifiers) & #PB_Canvas_Shift		; held to whichever way it has gone further
						If Abs(X - \DragOriginX) >= Abs(Y - \DragOriginY)
							\CurveDragValue = \CurveDrag\Value
						Else
							\CurveDragTime = \CurveDrag\Time
						EndIf
					EndIf
					\RedrawBody = #True
				EndIf
				Cursor = #PB_Cursor_Hand
				;}
			Case #Sequencer_Action_BoxInit, #Sequencer_Action_BoxDrag ;{
				If \Action = #Sequencer_Action_BoxInit
					If Abs(X - \DragOriginX) <= #Sequencer_Drag_Distance And Abs(Y - \DragOriginY) <= #Sequencer_Drag_Distance
						ProcedureReturn Cursor
					EndIf
					\Action = #Sequencer_Action_BoxDrag
				EndIf
				
				\BoxX = Max(Min(X, #Sequencer_List_Width + \BodyWidth), #Sequencer_List_Width)
				\BoxY = Max(Min(Y, #Sequencer_Ruler_Height + \BodyHeight), #Sequencer_Ruler_Height)
				\RedrawOverlay = #True
				;}
		EndSelect
	EndWith
	
	ProcedureReturn Cursor
EndProcedure

Procedure Sequencer_ApplyDrag(*GadgetData.SequencerData)
	With *GadgetData
		If \DragDelta = 0
			ProcedureReturn #False
		EndIf
		
		ForEach \Selection()
			\Selection()\Time + \DragDelta
		Next
		\DragDelta = 0
		
		ForEach \Items()
			Sequencer_SortMarks(\Items()\Flags())
			ForEach \Items()\Channels()
				Sequencer_SortMarks(\Items()\Channels()\Marks())
			Next
		Next
	EndWith
	
	ProcedureReturn #True
EndProcedure

Procedure Sequencer_Release(*GadgetData.SequencerData, X, Y)
	Protected Changed, Item
	Protected NewList *Found.Sequencer_Mark()
	
	With *GadgetData
		Select \Action
			Case #Sequencer_Action_MarkDrag ;{
				If Sequencer_ApplyDrag(*GadgetData)
					PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_SequencerMove)
				EndIf
				;}
			Case #Sequencer_Action_MarkInit ;{ A click without a drag on what was already selected picks it out of the group
				If \SoloMark And ListSize(\Selection()) > 1
					Sequencer_ClearSelection(*GadgetData)
					Sequencer_Select(*GadgetData, \SoloMark)
					PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_SequencerSelect)
				ElseIf \SoloItem
					Sequencer_MarksAt(\SoloItem, \SoloTime, *Found())
					If ListSize(*Found()) <> ListSize(\Selection())
						Sequencer_ClearSelection(*GadgetData)
						ForEach *Found()
							Sequencer_Select(*GadgetData, *Found())
						Next
						PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_SequencerSelect)
					EndIf
				EndIf
				;}
			Case #Sequencer_Action_RangeDrag ;{
				If \DragItem And (\DragFrom <> \DragItem\RangeStart Or \DragTo <> \DragItem\RangeEnd)
					\DragItem\RangeStart = \DragFrom
					\DragItem\RangeEnd = \DragTo
					PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_SequencerRange, Sequencer_IndexOf(*GadgetData, \DragItem))
				EndIf
				;}
			Case #Sequencer_Action_CurveDrag ;{
				If \CurveDrag And (\CurveDragTime <> \CurveDrag\Time Or \CurveDragValue <> \CurveDrag\Value)
					\CurveDoneData = \CurveDrag\Data
					\CurveDoneCurve = \CurveDragCurve
					\CurveDoneTime = \CurveDragTime
					\CurveDoneValue = \CurveDragValue
					ForEach \Curves()							; held where it was let go until the caller's new curves come
						ForEach \Curves()\Points()
							If \Curves()\Points()\Data = \CurveDoneData
								\Curves()\Points()\Time = \CurveDoneTime
							EndIf
						Next
					Next
					\CurveDrag\Value = \CurveDoneValue
					PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_SequencerCurveMove)
				EndIf
				;}
			Case #Sequencer_Action_BoxInit ;{ A click on bare band picks the row
				Sequencer_Pick(*GadgetData, Sequencer_ItemAt(*GadgetData, Y), \BoxAdd)
				;}
			Case #Sequencer_Action_BoxDrag ;{
				If Not \BoxAdd
					Changed = Sequencer_ClearSelection(*GadgetData)
				EndIf
				Changed | Sequencer_SelectBox(*GadgetData)
				If Changed
					PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_SequencerSelect)
				EndIf
				;}
			Case #Sequencer_Action_LengthDrag ;{
				If \LengthMark And \DragLength <> \LengthMark\Length
					\LengthMark\Length = \DragLength
					PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_SequencerMarkLength, \LengthMark)
				EndIf
				;}
			Case #Sequencer_Action_PlayRangeDrag, #Sequencer_Action_PlayRangeSweep ;{
				If \DragTo <= \DragFrom Or (\Action = #Sequencer_Action_PlayRangeSweep And Abs(X - \DragOriginX) <= #Sequencer_Drag_Distance)
					\DragFrom = 0						; a Shift+click on the ruler lets go of the range
					\DragTo = 0
				EndIf
				If \DragFrom <> \PlayFrom Or \DragTo <> \PlayTo
					\PlayFrom = \DragFrom
					\PlayTo = \DragTo
					PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_SequencerPlayRange)
				EndIf
				;}
		EndSelect
		
		Sequencer_CancelAction(*GadgetData)
	EndWith
EndProcedure

Procedure Sequencer_EventHandler(*GadgetData.SequencerData, *Event.Event)
	Protected HoverItem = -1, HoverFold, VScrollBar, HScrollBar, Item, Modifiers, Scale.d, Time.d, Pointer, Edge
	Protected Cursor = *GadgetData\EditCursor, *Mark.Sequencer_Mark, *Summary.Sequencer_Item, SummaryTime.d, *Range.Sequencer_Item
	Protected *Point.Sequencer_CurvePoint, Curve = -1, Legend = -1
	
	With *GadgetData
		Select *Event\EventType
			Case #MouseLeave ;{
				If \CurveHover Or \CurveHoverCurve >= 0 Or \LegendHover >= 0
					\CurveHover = #Null
					\CurveHoverCurve = -1
					\LegendHover = -1
					\RedrawBody = #True
				EndIf
				
				If \HoverItem > -1 Or \HoverMark Or \HoverSummary Or \HoverRange
					\HoverItem = -1
					\HoverFold = #False
					\HoverMark = #Null
					\HoverSummary = #Null
					\HoverRange = #Null
					\RedrawList = #True
					\RedrawBody = #True
				EndIf
				
				If \VScrollBar\MouseState
					\VScrollBar\MouseState = #Cold
					\RedrawBody = #True
				EndIf
				
				If \HScrollBar\MouseState
					\HScrollBar\MouseState = #Cold
					\RedrawBody = #True
				EndIf
				;}
			Case #MouseMove ;{
				Cursor = #PB_Cursor_Default
				
				If \Action > #Sequencer_Action_None ;{
					Cursor = Sequencer_Handle_Action(*GadgetData, *Event\MouseX, *Event\MouseY)
					;}
				ElseIf *Event\MouseX >= #Sequencer_List_Width ;{ Ruler, body and their bars
					If \VisibleVerticalScrollBar And (*Event\MouseX > \VScrollBar\OriginX Or \VScrollBar\Drag) And *Event\MouseY > #Sequencer_Ruler_Height
						\RedrawBody | ScrollBar_EventHandler(\VScrollBar, *Event)
						VScrollBar = #True
						If \VScrollBar\Drag
							\RedrawList = #True
						EndIf
					ElseIf \VisibleHorizontalScrollBar And (*Event\MouseY > \HScrollBar\OriginY Or \HScrollBar\Drag)
						\RedrawBody | ScrollBar_EventHandler(\HScrollBar, *Event)
						HScrollBar = #True
						If \HScrollBar\Drag
							\RedrawRuler = #True
						EndIf
					ElseIf *Event\MouseY >= #Sequencer_Ruler_Height And \CurveMode
						*Point = Sequencer_CurvePointAt(*GadgetData, *Event\MouseX, *Event\MouseY, @Curve)
						If Not *Point
							Legend = Sequencer_LegendAt(*GadgetData, *Event\MouseX, *Event\MouseY)
							If Legend < 0
								Curve = Sequencer_CurveLineAt(*GadgetData, *Event\MouseX, *Event\MouseY)
							EndIf
						EndIf
						If *Point Or Legend >= 0 Or Curve >= 0
							Cursor = #PB_Cursor_Hand
						EndIf
					ElseIf *Event\MouseY >= #Sequencer_Ruler_Height
						HoverItem = Sequencer_ItemAt(*GadgetData, *Event\MouseY)
						*Mark = Sequencer_MarkAt(*GadgetData, *Event\MouseX, *Event\MouseY)
						If Not *Mark
							*Summary = Sequencer_SummaryAt(*GadgetData, *Event\MouseX, *Event\MouseY, @SummaryTime)
						EndIf
						If Sequencer_RangeEdgeAt(*GadgetData, *Event\MouseX, *Event\MouseY)
							Cursor = #PB_Cursor_LeftRight
							*Range = @\Items()
						ElseIf Sequencer_SpanEndAt(*GadgetData, *Event\MouseX, *Event\MouseY)
							Cursor = #PB_Cursor_LeftRight
						EndIf
					ElseIf Sequencer_PlayRangeEdgeAt(*GadgetData, *Event\MouseX, *Event\MouseY) Or Abs(*Event\MouseX - Sequencer_TimeToX(*GadgetData, \Playhead)) <= #Sequencer_Player_Grab
						Cursor = #PB_Cursor_LeftRight
					EndIf
					;}
				ElseIf *Event\MouseY >= #Sequencer_Ruler_Height ;{ The names
					HoverItem = Sequencer_ItemAt(*GadgetData, *Event\MouseY)
					HoverFold = Sequencer_FoldAt(*GadgetData, *Event\MouseX, *Event\MouseY)
					;}
				EndIf
				
				If \Action = #Sequencer_Action_None
					If \VScrollBar\MouseState And VScrollBar = #False And \VScrollBar\Drag = #False
						\VScrollBar\MouseState = #Cold
						\RedrawBody = #True
					EndIf
					
					If \HScrollBar\MouseState And HScrollBar = #False And \HScrollBar\Drag = #False
						\HScrollBar\MouseState = #Cold
						\RedrawBody = #True
					EndIf
					
					If \HoverItem <> HoverItem Or \HoverFold <> HoverFold
						\HoverItem = HoverItem
						\HoverFold = HoverFold
						\RedrawList = #True
						\RedrawBody = #True
					EndIf
					
					If \HoverMark <> *Mark
						\HoverMark = *Mark
						\RedrawBody = #True
					EndIf
					
					If \HoverSummary <> *Summary Or (*Summary And \HoverSummaryTime <> SummaryTime)
						\HoverSummary = *Summary
						\HoverSummaryTime = SummaryTime
						\RedrawBody = #True
					EndIf
					
					If \HoverRange <> *Range
						\HoverRange = *Range
						\RedrawBody = #True
					EndIf
					
					If \CurveHover <> *Point
						\CurveHover = *Point
						\RedrawBody = #True
					EndIf
					
					If \CurveHoverCurve <> Curve Or (Curve >= 0 And Not *Point And (\CurveHoverX <> *Event\MouseX Or \CurveHoverY <> *Event\MouseY))
						\CurveHoverCurve = Curve
						\CurveHoverX = *Event\MouseX
						\CurveHoverY = *Event\MouseY
						\RedrawOverlay = #True
					EndIf
					
					If \LegendHover <> Legend
						\LegendHover = Legend
						\RedrawOverlay = #True
					EndIf
				EndIf
				;}
			Case #LeftButtonDown ;{
				If \VScrollBar\MouseState ;{
					\RedrawBody | ScrollBar_EventHandler(\VScrollBar, *Event)
					\RedrawList = #True
					;}
				ElseIf \HScrollBar\MouseState ;{
					\RedrawBody | ScrollBar_EventHandler(\HScrollBar, *Event)
					\RedrawRuler = #True
					;}
				ElseIf *Event\MouseX >= #Sequencer_List_Width ;{ Ruler or body
					If *Event\MouseY < #Sequencer_Ruler_Height
						Edge = Sequencer_PlayRangeEdgeAt(*GadgetData, *Event\MouseX, *Event\MouseY)
						\DragFrom = \PlayFrom
						\DragTo = \PlayTo
						\DragOriginX = *Event\MouseX
						If Edge
							\Action = #Sequencer_Action_PlayRangeDrag
							\DragEdge = Edge
						ElseIf \OriginalVT\GetGadgetAttribute(\this, #PB_Canvas_Modifiers) & #PB_Canvas_Shift
							\Action = #Sequencer_Action_PlayRangeSweep
							\PlayAnchor = Sequencer_Clamp(Sequencer_Snap(*GadgetData, Sequencer_XToTime(*GadgetData, *Event\MouseX)), 0, \Duration)
						Else
							\Action = #Sequencer_Action_PlayheadDrag
							Sequencer_MovePlayhead(*GadgetData, Sequencer_XToTime(*GadgetData, *Event\MouseX))
						EndIf
						Cursor = #PB_Cursor_LeftRight
					ElseIf \CurveMode
						Sequencer_CurvePress(*GadgetData, *Event\MouseX, *Event\MouseY)
					Else
						Sequencer_Press(*GadgetData, *Event\MouseX, *Event\MouseY)
					EndIf
					;}
				ElseIf *Event\MouseY >= #Sequencer_Ruler_Height ;{ The names: a fold, or the row
					If Sequencer_FoldAt(*GadgetData, *Event\MouseX, *Event\MouseY)
						\Items()\Folded = Bool(Not \Items()\Folded)
						Item = ListIndex(\Items())
						Sequencer_Layout(*GadgetData)
						PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_SequencerFold, Item)
						\RedrawList = #True
						\RedrawBody = #True
					ElseIf \OriginalVT\GetGadgetAttribute(\this, #PB_Canvas_Modifiers) & #Modifier_Shortcut
						Sequencer_TogglePicked(*GadgetData, Sequencer_ItemAt(*GadgetData, *Event\MouseY))
					Else
						Sequencer_Pick(*GadgetData, Sequencer_ItemAt(*GadgetData, *Event\MouseY), #False)
					EndIf
					;}
				EndIf
				;}
			Case #LeftButtonUp ;{
				If \Action > #Sequencer_Action_None
					Sequencer_Release(*GadgetData, *Event\MouseX, *Event\MouseY)
				EndIf
				
				If \VScrollBar\Drag
					\RedrawBody | ScrollBar_EventHandler(\VScrollBar, *Event)
				EndIf
				If \HScrollBar\Drag
					\RedrawBody | ScrollBar_EventHandler(\HScrollBar, *Event)
				EndIf
				;}
			Case #RightButtonDown, #LostFocus ;{
				If \Action > #Sequencer_Action_None
					Sequencer_CancelAction(*GadgetData)
				EndIf
				;}
			Case #MouseWheel ;{
				Modifiers = \OriginalVT\GetGadgetAttribute(\this, #PB_Canvas_Modifiers)
				
				If Modifiers & #Modifier_Shortcut ;{ Zoom about the pointer
					Pointer = Max(*Event\MouseX, #Sequencer_List_Width + #Sequencer_Pad)
					Time = Sequencer_XToTime(*GadgetData, Pointer)
					Scale = Sequencer_Clamp(\Scale * Pow(#Sequencer_ZoomStep, *Event\Param), Sequencer_FitScale(*GadgetData), #Sequencer_MaxScale)
					
					If Scale <> \Scale
						\Scale = Scale
						\Fitted = Bool(Scale <= Sequencer_FitScale(*GadgetData) * 1.0001)
						Sequencer_UpdateHScrollBar(*GadgetData)
						ScrollBar_SetState_Meta(\HScrollBar, Round((Time - (Pointer - #Sequencer_List_Width - #Sequencer_Pad) / \Scale) * 1000, #PB_Round_Nearest))
						\RedrawRuler = #True
						\RedrawBody = #True
					EndIf
					;}
				ElseIf Modifiers & #PB_Canvas_Shift ;{ Sideways
					If \VisibleHorizontalScrollBar
						ScrollBar_SetState_Meta(\HScrollBar, \HScrollBar\State - *Event\Param * Max(\HScrollBar\PageLength / 8, 1))
						\RedrawRuler = #True
						\RedrawBody = #True
					EndIf
					;}
				ElseIf \VisibleVerticalScrollBar ;{
					ScrollBar_SetState_Meta(\VScrollBar, \VScrollBar\State - *Event\Param * #Sequencer_Item_Height)
					\RedrawList = #True
					\RedrawBody = #True
					*Event\EventType = #MouseMove
					Sequencer_EventHandler(*GadgetData, *Event)
					;}
				EndIf
				;}
			Case #KeyDown ;{
				Select *Event\Param
					Case #PB_Shortcut_Delete, #Shortcut_Erase
						If \Action = #Sequencer_Action_None
							PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_SequencerDelete)
						EndIf
					Case #PB_Shortcut_Escape
						If \Action > #Sequencer_Action_None
							Sequencer_CancelAction(*GadgetData)
						ElseIf Sequencer_ClearSelection(*GadgetData)
							\RedrawBody = #True
							PostEvent(#PB_Event_Gadget, \ParentWindow, \Gadget, #EventType_SequencerSelect)
						EndIf
				EndSelect
				;}
		EndSelect
		
		If Cursor <> \EditCursor
			\EditCursor = Cursor
			\OriginalVT\SetGadgetAttribute(\this, #PB_Canvas_Cursor, \EditCursor)
		EndIf
		
		Sequencer_Draw(*GadgetData)
	EndWith
EndProcedure

;- Rows
Procedure Sequencer_AddItem(*This.PB_Gadget, Position.l, *Text, ImageID, Flags.l)
	Protected *GadgetData.SequencerData = *this\vt, *NewItem.Sequencer_Item, Result
	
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
		
		*NewItem\Text = PeekGadgetText(*Text)
		*NewItem\Folded = #True
		*NewItem\RangeEnd = \Duration
		
		Sequencer_Layout(*GadgetData)
		\RedrawList = #True
		\RedrawBody = #True
		Sequencer_Draw(*GadgetData)
	EndWith
	
	ProcedureReturn Result
EndProcedure

Procedure Sequencer_RemoveItem(*This.PB_Gadget, Position.l)
	Protected *GadgetData.SequencerData = *this\vt, *Item.Sequencer_Item
	
	With *GadgetData
		If Position < 0 Or Not SelectElement(\Items(), Position)
			ProcedureReturn #False
		EndIf
		
		*Item = @\Items()
		Sequencer_ForgetItem(*GadgetData, *Item)
		ChangeCurrentElement(\Items(), *Item)
		DeleteElement(\Items())
		
		\State = IndexAfterRemove(\State, Position)
		\HoverItem = -1
		
		Sequencer_Layout(*GadgetData)
		\RedrawList = #True
		\RedrawBody = #True
		Sequencer_Draw(*GadgetData)
	EndWith
	
	ProcedureReturn #True
EndProcedure

Procedure Sequencer_CountItem(*this.PB_Gadget)
	Protected *GadgetData.SequencerData = *this\vt
	ProcedureReturn ListSize(*GadgetData\Items())
EndProcedure

Procedure Sequencer_ClearItems(*this.PB_Gadget)
	Protected *GadgetData.SequencerData = *this\vt
	
	With *GadgetData
		ClearList(\Selection())
		ClearList(\Items())
		
		\State = -1
		\HoverItem = -1
		\HoverFold = #False
		\HoverMark = #Null
		\HoverSummary = #Null
		\HoverRange = #Null
		Sequencer_CancelAction(*GadgetData)
		
		ScrollBar_SetState_Meta(\VScrollBar, 0)
		Sequencer_Layout(*GadgetData)
		
		\RedrawAll = #True
		Sequencer_Draw(*GadgetData)
	EndWith
EndProcedure

Procedure.s Sequencer_GetItemText(*this.PB_Gadget, Position.l, Column.l)
	; Column 0 is the name, 1 the caption beside it, 2 what the band says while it holds nothing.
	Protected *GadgetData.SequencerData = *this\vt
	
	If Position >= 0 And SelectElement(*GadgetData\Items(), Position)
		Select Column
			Case 1
				ProcedureReturn *GadgetData\Items()\Caption
			Case 2
				ProcedureReturn *GadgetData\Items()\Note
			Default
				ProcedureReturn *GadgetData\Items()\Text
		EndSelect
	EndIf
	
	ProcedureReturn ""
EndProcedure

Procedure Sequencer_SetItemText(*this.PB_Gadget, Position.l, *Text, Column.l)
	Protected *GadgetData.SequencerData = *this\vt
	
	With *GadgetData
		If Position >= 0 And SelectElement(\Items(), Position)
			Select Column
				Case 1
					\Items()\Caption = PeekGadgetText(*Text)
				Case 2
					\Items()\Note = PeekGadgetText(*Text)
				Default
					\Items()\Text = PeekGadgetText(*Text)
			EndSelect
			
			\RedrawList = #True
			\RedrawBody = #True
			Sequencer_Draw(*GadgetData)
		EndIf
	EndWith
EndProcedure

Procedure Sequencer_GetItemData(*this.PB_Gadget, Position.l)
	Protected *GadgetData.SequencerData = *this\vt
	
	If Position >= 0 And SelectElement(*GadgetData\Items(), Position)
		ProcedureReturn *GadgetData\Items()\Data
	EndIf
	
	ProcedureReturn 0
EndProcedure

Procedure Sequencer_SetItemData(*this.PB_Gadget, Position.l, *Data)
	Protected *GadgetData.SequencerData = *this\vt
	
	If Position >= 0 And SelectElement(*GadgetData\Items(), Position)
		*GadgetData\Items()\Data = *Data
	EndIf
EndProcedure

Procedure Sequencer_GetItemState(*this.PB_Gadget, Position.l)
	; Nonzero when the row is the current one, or picked with it - the same answer a multi-select ListViewGadget gives.
	Protected *GadgetData.SequencerData = *this\vt
	
	If Position > -1 And Position = *GadgetData\State
		ProcedureReturn #True
	EndIf
	If Position > -1 And SelectElement(*GadgetData\Items(), Position)
		ProcedureReturn *GadgetData\Items()\Picked
	EndIf
	ProcedureReturn #False
EndProcedure

Procedure Sequencer_SetState(*this.PB_Gadget, State)
	Protected *GadgetData.SequencerData = *this\vt
	
	With *GadgetData
		\State = Clamp(State, -1, ListSize(\Items()) - 1)
		Sequencer_VerticalFocus(*GadgetData)
		\RedrawList = #True
		\RedrawBody = #True
		Sequencer_Draw(*GadgetData)
	EndWith
EndProcedure

Procedure Sequencer_SetItemState(*this.PB_Gadget, Position.l, State.l)
	; 1 makes the row current; #Sequencer_Picked picks it alongside, and 0 lets a picked one go.
	Protected *GadgetData.SequencerData = *this\vt
	
	If Position < 0 Or Position >= ListSize(*GadgetData\Items())
		ProcedureReturn
	EndIf
	If State = #Sequencer_Picked Or (State = 0 And Position <> *GadgetData\State)
		SelectElement(*GadgetData\Items(), Position)
		*GadgetData\Items()\Picked = Bool(State = #Sequencer_Picked And Position <> *GadgetData\State)
		*GadgetData\RedrawList = #True
		*GadgetData\RedrawBody = #True
		Sequencer_Draw(*GadgetData)
	ElseIf State
		Sequencer_SetState(*this, Position)
	EndIf
EndProcedure

Procedure Sequencer_GetItemAttribute(*this.PB_Gadget, Position.l, Attribute.l)
	Protected *GadgetData.SequencerData = *this\vt
	
	With *GadgetData
		If Position > -1 And SelectElement(\Items(), Position)
			Select Attribute
				Case #Attribute_Sequencer_Folded
					ProcedureReturn \Items()\Folded
				Case #Attribute_Sequencer_ChannelCount
					ProcedureReturn ListSize(\Items()\Channels())
				Case #Attribute_Sequencer_HasRange
					ProcedureReturn \Items()\HasRange
				Case #Attribute_Sequencer_FlagBars
					ProcedureReturn \Items()\FlagBars
			EndSelect
		EndIf
	EndWith
	
	ProcedureReturn 0
EndProcedure

Procedure Sequencer_SetItemAttribute(*this.PB_Gadget, Position.l, Attribute.l, Value.l)
	Protected *GadgetData.SequencerData = *this\vt
	
	With *GadgetData
		If Position < 0 Or Not SelectElement(\Items(), Position)
			ProcedureReturn #False
		EndIf
		
		Select Attribute
			Case #Attribute_Sequencer_Folded
				\Items()\Folded = Bool(Value)
				Sequencer_Layout(*GadgetData)
				\RedrawList = #True
			Case #Attribute_Sequencer_HasRange
				\Items()\HasRange = Bool(Value)
			Case #Attribute_Sequencer_FlagBars
				\Items()\FlagBars = Bool(Value)
			Default
				ProcedureReturn #False
		EndSelect
		
		\RedrawBody = #True
		Sequencer_Draw(*GadgetData)
	EndWith
	
	ProcedureReturn #True
EndProcedure

;- Channels and marks
Procedure.i AddSequencerChannel(Gadget, Item, Text.s, Kind = #Sequencer_Keys)
	Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.SequencerData, Result = -1
	
	If Not *this
		ProcedureReturn -1
	EndIf
	
	*GadgetData = *this\vt
	
	With *GadgetData
		If Item < 0 Or Not SelectElement(\Items(), Item)
			ProcedureReturn -1
		EndIf
		
		LastElement(\Items()\Channels())
		AddElement(\Items()\Channels())
		\Items()\Channels()\Text = Text
		\Items()\Channels()\Kind = Kind
		Result = ListIndex(\Items()\Channels())
		
		Sequencer_Layout(*GadgetData)
		\RedrawList = #True
		\RedrawBody = #True
		Sequencer_Draw(*GadgetData)
	EndWith
	
	ProcedureReturn Result
EndProcedure

Procedure.i AddSequencerMark(Gadget, Item, Channel, Time.d, Text.s = "", *Data = 0)
	Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.SequencerData, *Item.Sequencer_Item, *Channel.Sequencer_Channel, *Mark.Sequencer_Mark
	
	If Not *this
		ProcedureReturn #Null
	EndIf
	
	*GadgetData = *this\vt
	
	With *GadgetData
		If Item < 0 Or Not SelectElement(\Items(), Item)
			ProcedureReturn #Null
		EndIf
		*Item = @\Items()
		
		If Channel < 0
			LastElement(*Item\Flags())
			*Mark = AddElement(*Item\Flags())
		ElseIf SelectElement(*Item\Channels(), Channel)
			*Channel = @*Item\Channels()
			LastElement(*Channel\Marks())
			*Mark = AddElement(*Channel\Marks())
			*Mark\Channel = *Channel
		Else
			ProcedureReturn #Null
		EndIf
		
		*Mark\Item = *Item
		*Mark\Time = Time
		*Mark\Text = Text
		*Mark\Data = *Data
		
		If *Channel
			Sequencer_SortMarks(*Channel\Marks())
		Else
			Sequencer_SortMarks(*Item\Flags())
		EndIf
		
		\RedrawBody = #True
		Sequencer_Draw(*GadgetData)
	EndWith
	
	ProcedureReturn *Mark
EndProcedure

Procedure RemoveSequencerMark(Gadget, *Mark.Sequencer_Mark)
	Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.SequencerData, *Channel.Sequencer_Channel, *Item.Sequencer_Item
	
	If Not *this Or Not *Mark
		ProcedureReturn #False
	EndIf
	
	*GadgetData = *this\vt
	Sequencer_Forget(*GadgetData, *Mark)
	
	If *Mark\Channel
		*Channel = *Mark\Channel
		ChangeCurrentElement(*Channel\Marks(), *Mark)
		DeleteElement(*Channel\Marks())
	Else
		*Item = *Mark\Item
		ChangeCurrentElement(*Item\Flags(), *Mark)
		DeleteElement(*Item\Flags())
	EndIf
	
	*GadgetData\RedrawBody = #True
	Sequencer_Draw(*GadgetData)
	
	ProcedureReturn #True
EndProcedure

Procedure.i CountSequencerMarks(Gadget, Item, Channel)
	Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.SequencerData
	
	If Not *this
		ProcedureReturn 0
	EndIf
	
	*GadgetData = *this\vt
	
	With *GadgetData
		If Item < 0 Or Not SelectElement(\Items(), Item)
			ProcedureReturn 0
		ElseIf Channel < 0
			ProcedureReturn ListSize(\Items()\Flags())
		ElseIf SelectElement(\Items()\Channels(), Channel)
			ProcedureReturn ListSize(\Items()\Channels()\Marks())
		EndIf
	EndWith
	
	ProcedureReturn 0
EndProcedure

Procedure.i GetSequencerMark(Gadget, Item, Channel, Index)
	Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.SequencerData
	
	If Not *this Or Index < 0
		ProcedureReturn #Null
	EndIf
	
	*GadgetData = *this\vt
	
	With *GadgetData
		If Item < 0 Or Not SelectElement(\Items(), Item)
			ProcedureReturn #Null
		ElseIf Channel < 0
			If SelectElement(\Items()\Flags(), Index)
				ProcedureReturn @\Items()\Flags()
			EndIf
		ElseIf SelectElement(\Items()\Channels(), Channel)
			If SelectElement(\Items()\Channels()\Marks(), Index)
				ProcedureReturn @\Items()\Channels()\Marks()
			EndIf
		EndIf
	EndWith
	
	ProcedureReturn #Null
EndProcedure

Procedure.d GetSequencerMarkTime(Gadget, *Mark.Sequencer_Mark)
	If *Mark
		ProcedureReturn *Mark\Time
	EndIf
	
	ProcedureReturn 0
EndProcedure

Procedure SetSequencerMarkTime(Gadget, *Mark.Sequencer_Mark, Time.d)
	Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.SequencerData, *Channel.Sequencer_Channel, *Item.Sequencer_Item
	
	If Not *this Or Not *Mark
		ProcedureReturn #False
	EndIf
	
	*GadgetData = *this\vt
	*Mark\Time = Time
	
	If *Mark\Channel
		*Channel = *Mark\Channel
		Sequencer_SortMarks(*Channel\Marks())
	Else
		*Item = *Mark\Item
		Sequencer_SortMarks(*Item\Flags())
	EndIf
	
	*GadgetData\RedrawBody = #True
	Sequencer_Draw(*GadgetData)
	
	ProcedureReturn #True
EndProcedure

Procedure.s GetSequencerMarkText(Gadget, *Mark.Sequencer_Mark)
	If *Mark
		ProcedureReturn *Mark\Text
	EndIf
	
	ProcedureReturn ""
EndProcedure

Procedure SetSequencerMarkText(Gadget, *Mark.Sequencer_Mark, Text.s)
	Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.SequencerData
	
	If Not *this Or Not *Mark
		ProcedureReturn #False
	EndIf
	
	*GadgetData = *this\vt
	*Mark\Text = Text
	*GadgetData\RedrawBody = #True
	Sequencer_Draw(*GadgetData)
	
	ProcedureReturn #True
EndProcedure

Procedure.i GetSequencerMarkAttribute(Gadget, *Mark.Sequencer_Mark, Attribute)
	Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.SequencerData, *Item.Sequencer_Item
	
	If Not *this Or Not *Mark
		ProcedureReturn 0
	EndIf
	
	*GadgetData = *this\vt
	
	Select Attribute
		Case #Attribute_SequencerMark_Item
			ProcedureReturn Sequencer_IndexOf(*GadgetData, *Mark\Item)
		Case #Attribute_SequencerMark_Channel
			If *Mark\Channel
				*Item = *Mark\Item
				ForEach *Item\Channels()
					If @*Item\Channels() = *Mark\Channel
						ProcedureReturn ListIndex(*Item\Channels())
					EndIf
				Next
			EndIf
			ProcedureReturn -1
		Case #Attribute_SequencerMark_Selected
			ProcedureReturn *Mark\Selected
		Case #Attribute_SequencerMark_Data
			ProcedureReturn *Mark\Data
		Case #Attribute_SequencerMark_Color
			ProcedureReturn *Mark\Color
		Case #Attribute_SequencerMark_Period
			ProcedureReturn *Mark\Period
		Case #Attribute_SequencerMark_Once
			ProcedureReturn *Mark\Once
		Case #Attribute_SequencerMark_Length
			ProcedureReturn Round(*Mark\Length * 1000, #PB_Round_Nearest)
	EndSelect
	
	ProcedureReturn 0
EndProcedure

Procedure SetSequencerMarkAttribute(Gadget, *Mark.Sequencer_Mark, Attribute, Value)
	Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.SequencerData
	
	If Not *this Or Not *Mark
		ProcedureReturn #False
	EndIf
	
	*GadgetData = *this\vt
	
	Select Attribute
		Case #Attribute_SequencerMark_Selected
			If Value
				Sequencer_Select(*GadgetData, *Mark)
			Else
				Sequencer_Deselect(*GadgetData, *Mark)
			EndIf
		Case #Attribute_SequencerMark_Data
			*Mark\Data = Value
			ProcedureReturn #True
		Case #Attribute_SequencerMark_Color
			*Mark\Color = Value
		Case #Attribute_SequencerMark_Period
			If *Mark\Period = Value
				ProcedureReturn #True
			EndIf
			*Mark\Period = Value
		Case #Attribute_SequencerMark_Once
			If *Mark\Once = Bool(Value)
				ProcedureReturn #True
			EndIf
			*Mark\Once = Bool(Value)
		Case #Attribute_SequencerMark_Length
			If Round(*Mark\Length * 1000, #PB_Round_Nearest) = Value
				ProcedureReturn #True
			EndIf
			*Mark\Length = Value * 0.001
		Default
			ProcedureReturn #False
	EndSelect
	
	*GadgetData\RedrawBody = #True
	Sequencer_Draw(*GadgetData)
	
	ProcedureReturn #True
EndProcedure

Procedure.i SelectedSequencerMark(Gadget, Index = 0)
	Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.SequencerData
	
	If Not *this Or Index < 0
		ProcedureReturn #Null
	EndIf
	
	*GadgetData = *this\vt
	If SelectElement(*GadgetData\Selection(), Index)
		ProcedureReturn *GadgetData\Selection()
	EndIf
	
	ProcedureReturn #Null
EndProcedure

Procedure.i CountSelectedSequencerMarks(Gadget)
	Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.SequencerData
	
	If Not *this
		ProcedureReturn 0
	EndIf
	
	*GadgetData = *this\vt
	ProcedureReturn ListSize(*GadgetData\Selection())
EndProcedure

Procedure ClearSequencerSelection(Gadget)
	Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.SequencerData
	
	If Not *this
		ProcedureReturn
	EndIf
	
	*GadgetData = *this\vt
	If Sequencer_ClearSelection(*GadgetData)
		*GadgetData\RedrawBody = #True
		Sequencer_Draw(*GadgetData)
	EndIf
EndProcedure

;- Curves
Procedure ClearSequencerCurves(Gadget, Note.s = "")
	Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.SequencerData
	
	If Not *this
		ProcedureReturn
	EndIf
	
	*GadgetData = *this\vt
	
	With *GadgetData
		If \Action = #Sequencer_Action_CurveInit Or \Action = #Sequencer_Action_CurveDrag
			Sequencer_CancelAction(*GadgetData)
		EndIf
		\CurveHover = #Null
		\CurveHoverCurve = -1
		\LegendHover = -1
		\CurveDrag = #Null
		ClearList(\Curves())
		ClearList(\Bands())
		\CurveNote = Note
		\CurveFitStale = #True
		\RedrawBody = #True
		Sequencer_Draw(*GadgetData)
	EndWith
EndProcedure

Procedure.i AddSequencerBand(Gadget, Text.s, Unit.s = "")
	Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.SequencerData
	
	If Not *this
		ProcedureReturn -1
	EndIf
	
	*GadgetData = *this\vt
	
	With *GadgetData
		LastElement(\Bands())
		AddElement(\Bands())
		\Bands()\Text = Text
		\Bands()\Unit = Unit
		\CurveFitStale = #True
		\RedrawBody = #True
		Sequencer_Draw(*GadgetData)
		ProcedureReturn ListSize(\Bands()) - 1
	EndWith
EndProcedure

Procedure.i AddSequencerCurve(Gadget, Band, Text.s, Color, From.d, Interval.d, Count, *Samples)
	Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.SequencerData, i
	
	If Not *this Or Count < 2 Or Interval <= 0 Or Not *Samples
		ProcedureReturn -1
	EndIf
	
	*GadgetData = *this\vt
	
	With *GadgetData
		If Band < 0 Or Band >= ListSize(\Bands())
			ProcedureReturn -1
		EndIf
		
		LastElement(\Curves())
		AddElement(\Curves())
		\Curves()\Band = Band
		\Curves()\Text = Text
		\Curves()\Color = Color
		SelectElement(\Bands(), Band)
		\Curves()\Hidden = Bool(FindMapElement(\CurveHidden(), \Bands()\Text + "/" + Text))
		\Curves()\From = From
		\Curves()\Interval = Interval
		\Curves()\Count = Count
		Dim \Curves()\Samples(Count - 1)
		For i = 0 To Count - 1
			\Curves()\Samples(i) = PeekD(*Samples + i * SizeOf(Double))
		Next
		
		\CurveFitStale = #True
		\RedrawBody = #True
		Sequencer_Draw(*GadgetData)
		ProcedureReturn ListSize(\Curves()) - 1
	EndWith
EndProcedure

Procedure AddSequencerCurvePoint(Gadget, Curve, Time.d, Value.d, *Data)
	Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.SequencerData
	
	If Not *this
		ProcedureReturn #False
	EndIf
	
	*GadgetData = *this\vt
	
	With *GadgetData
		If Curve < 0 Or Not SelectElement(\Curves(), Curve)
			ProcedureReturn #False
		EndIf
		
		LastElement(\Curves()\Points())
		AddElement(\Curves()\Points())
		\Curves()\Points()\Time = Time
		\Curves()\Points()\Value = Value
		\Curves()\Points()\Data = *Data
		SortStructuredList(\Curves()\Points(), #PB_Sort_Ascending, OffsetOf(Sequencer_CurvePoint\Time), #PB_Double)
		
		\CurveFitStale = #True
		\RedrawBody = #True
		Sequencer_Draw(*GadgetData)
	EndWith
	
	ProcedureReturn #True
EndProcedure

Procedure.i GetSequencerCurveDrag(Gadget, *Time.Double, *Value.Double, *Curve.Integer)
	Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.SequencerData
	
	If Not *this
		ProcedureReturn #Null
	EndIf
	
	*GadgetData = *this\vt
	
	With *GadgetData
		If *Time
			*Time\d = \CurveDoneTime
		EndIf
		If *Value
			*Value\d = \CurveDoneValue
		EndIf
		If *Curve
			*Curve\i = \CurveDoneCurve
		EndIf
		ProcedureReturn \CurveDoneData
	EndWith
EndProcedure

;- Ranges and time
Procedure SetSequencerRange(Gadget, Item, Start.d, Finish.d)
	Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.SequencerData
	
	If Not *this
		ProcedureReturn #False
	EndIf
	
	*GadgetData = *this\vt
	
	With *GadgetData
		If Item < 0 Or Not SelectElement(\Items(), Item)
			ProcedureReturn #False
		EndIf
		
		\Items()\RangeStart = Start
		\Items()\RangeEnd = Finish
		\Items()\HasRange = #True
		
		\RedrawBody = #True
		Sequencer_Draw(*GadgetData)
	EndWith
	
	ProcedureReturn #True
EndProcedure

Procedure.i GetSequencerRange(Gadget, Item, *Start.Double, *Finish.Double)
	Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.SequencerData
	
	If Not *this
		ProcedureReturn #False
	EndIf
	
	*GadgetData = *this\vt
	
	With *GadgetData
		If Item < 0 Or Not SelectElement(\Items(), Item) Or Not \Items()\HasRange
			ProcedureReturn #False
		EndIf
		
		If *Start
			*Start\d = \Items()\RangeStart
		EndIf
		If *Finish
			*Finish\d = \Items()\RangeEnd
		EndIf
	EndWith
	
	ProcedureReturn #True
EndProcedure

Procedure SetSequencerPlayRange(Gadget, Start.d, Finish.d)
	Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.SequencerData
	
	If Not *this
		ProcedureReturn
	EndIf
	
	*GadgetData = *this\vt
	
	With *GadgetData
		Start = Sequencer_Clamp(Start, 0, \Duration)
		Finish = Sequencer_Clamp(Finish, 0, \Duration)
		If Finish <= Start
			Start = 0
			Finish = 0
		EndIf
		\PlayFrom = Start
		\PlayTo = Finish
		
		\RedrawRuler = #True
		\RedrawOverlay = #True
		Sequencer_Draw(*GadgetData)
	EndWith
EndProcedure

Procedure.i GetSequencerPlayRange(Gadget, *Start.Double, *Finish.Double)
	Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.SequencerData
	
	If Not *this
		ProcedureReturn #False
	EndIf
	
	*GadgetData = *this\vt
	
	With *GadgetData
		If *Start
			*Start\d = \PlayFrom
		EndIf
		If *Finish
			*Finish\d = \PlayTo
		EndIf
		ProcedureReturn Bool(\PlayTo > \PlayFrom)
	EndWith
EndProcedure

Procedure SetSequencerDuration(Gadget, Seconds.d)
	Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.SequencerData
	
	If Not *this
		ProcedureReturn
	EndIf
	
	*GadgetData = *this\vt
	
	With *GadgetData
		If Seconds < 0.001
			Seconds = 0.001
		EndIf
		\Duration = Seconds
		\Playhead = Sequencer_Clamp(\Playhead, 0, \Duration)
		\PlayTo = Sequencer_Clamp(\PlayTo, 0, \Duration)
		If \PlayTo <= \PlayFrom
			\PlayFrom = 0
			\PlayTo = 0
		EndIf
		Sequencer_UpdateHScrollBar(*GadgetData)
		
		\RedrawRuler = #True
		\RedrawBody = #True
		Sequencer_Draw(*GadgetData)
	EndWith
EndProcedure

Procedure.d GetSequencerDuration(Gadget)
	Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.SequencerData
	
	If Not *this
		ProcedureReturn 0
	EndIf
	
	*GadgetData = *this\vt
	ProcedureReturn *GadgetData\Duration
EndProcedure

Procedure SetSequencerPlayhead(Gadget, Seconds.d)
	Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.SequencerData
	
	If Not *this
		ProcedureReturn
	EndIf
	
	*GadgetData = *this\vt
	
	With *GadgetData
		If \Action = #Sequencer_Action_PlayheadDrag		; the user's hand is on it
			ProcedureReturn
		EndIf
		
		Seconds = Sequencer_Clamp(Seconds, 0, \Duration)
		If Seconds = \Playhead
			ProcedureReturn
		EndIf
		\Playhead = Seconds
		
		If Sequencer_HorizontalFocus(*GadgetData, \Playhead)
			\RedrawBody = #True
		EndIf
		\RedrawRuler = #True
		\RedrawOverlay = #True
		Sequencer_Draw(*GadgetData)
	EndWith
EndProcedure

Procedure.d GetSequencerPlayhead(Gadget)
	Protected *this.PB_Gadget = IsGadget(Gadget), *GadgetData.SequencerData
	
	If Not *this
		ProcedureReturn 0
	EndIf
	
	*GadgetData = *this\vt
	ProcedureReturn *GadgetData\Playhead
EndProcedure

;- Gadget attributes
Procedure Sequencer_GetAttribute(*This.PB_Gadget, Attribute)
	Protected *GadgetData.SequencerData = *this\vt
	
	With *GadgetData
		Select Attribute
			Case #Attribute_Sequencer_FrameRate
				ProcedureReturn \FrameRate
			Case #Attribute_Sequencer_Fitted
				ProcedureReturn \Fitted
			Case #Attribute_Sequencer_Scale
				ProcedureReturn Round(\Scale, #PB_Round_Nearest)
			Case #Attribute_Sequencer_HoverItem
				ProcedureReturn \HoverItem
			Case #Attribute_Sequencer_CurveMode
				ProcedureReturn \CurveMode
			Case #Attribute_Sequencer_Looping
				ProcedureReturn \Looping
		EndSelect
	EndWith
	
	ProcedureReturn Default_GetAttribute(*This, Attribute)
EndProcedure

Procedure Sequencer_SetAttribute(*This.PB_Gadget, Attribute.l, Value)
	Protected *GadgetData.SequencerData = *this\vt
	
	With *GadgetData
		Select Attribute
			Case #Attribute_Sequencer_FrameRate ;{
				\FrameRate = Max(Value, 0)
				;}
			Case #Attribute_Sequencer_Fitted ;{
				\Fitted = Bool(Value)
				Sequencer_UpdateHScrollBar(*GadgetData)
				\RedrawRuler = #True
				\RedrawBody = #True
				;}
			Case #Attribute_Sequencer_CurveMode ;{
				If Bool(Value) <> \CurveMode
					\CurveMode = Bool(Value)
					Sequencer_CancelAction(*GadgetData)
					\HoverMark = #Null
					\HoverSummary = #Null
					\HoverRange = #Null
					\CurveHover = #Null
					\CurveHoverCurve = -1
					\LegendHover = -1
				EndIf
				;}
			Case #Attribute_Sequencer_Looping ;{
				\Looping = Bool(Value)
				\RedrawRuler = #True
				;}
			Case #Attribute_Sequencer_Scale ;{
				\Scale = Sequencer_Clamp(Value, Sequencer_FitScale(*GadgetData), #Sequencer_MaxScale)
				\Fitted = Bool(\Scale <= Sequencer_FitScale(*GadgetData) * 1.0001)
				Sequencer_UpdateHScrollBar(*GadgetData)
				\RedrawRuler = #True
				\RedrawBody = #True
				;}
			Default
				ProcedureReturn Default_SetAttribute(*This, Attribute, Value)
		EndSelect
		
		Sequencer_Draw(*GadgetData)
	EndWith
	
	ProcedureReturn #True
EndProcedure

;- Housekeeping
Procedure Sequencer_LayoutMeta(*GadgetData.SequencerData)
	; Put the two bars back where the current size says they belong.
	With *GadgetData
		\BodyHeight = \Height - BorderMargin - #Sequencer_Ruler_Height
		\BodyWidth = \Width - BorderMargin - #Sequencer_List_Width
		
		ScrollBar_ResizeMeta(\VScrollBar, \Width - #Sequencer_TrackBarThickness - BorderMargin - 2, #Sequencer_Ruler_Height + BorderMargin,
		                     #Sequencer_TrackBarThickness, Max(\BodyHeight - 1 - BorderMargin, 1))
		
		ScrollBar_ResizeMeta(\HScrollBar, #Sequencer_List_Width + BorderMargin, \Height - #Sequencer_TrackBarThickness - BorderMargin - 2,
		                     Max(\BodyWidth - #Sequencer_TrackBarThickness - BorderMargin - 2, 1), #Sequencer_TrackBarThickness)
		
		Sequencer_UpdateHScrollBar(*GadgetData)
		Sequencer_Layout(*GadgetData)
	EndWith
EndProcedure

Procedure Sequencer_Resize(*This.PB_Gadget, x.l, y.l, Width.l, Height.l)
	Protected *GadgetData.SequencerData = *this\vt
	
	*this\VT = *GadgetData\OriginalVT
	ResizeGadget(*GadgetData\Gadget, x, y, Width, Height)
	*this\VT = *GadgetData
	
	With *GadgetData
		\Width = GadgetWidth(\Gadget)
		\Height = GadgetHeight(\Gadget)
		
		Sequencer_LayoutMeta(*GadgetData)
		
		\RedrawAll = #True
		Sequencer_Draw(*GadgetData)
	EndWith
EndProcedure

Procedure Sequencer_Free(*this.PB_Gadget)
	Protected *GadgetData.SequencerData = *this\vt
	
	With *GadgetData
		If \BodyCache
			FreeImage(\BodyCache)
		EndIf
		FreeStructureX(\VScrollBar)
		FreeStructureX(\HScrollBar)
	EndWith
	
	ProcedureReturn Default_FreeGadget(*this)
EndProcedure

Procedure Sequencer_Meta(*GadgetData.SequencerData, *ThemeData, Gadget, x, y, Width, Height, Flags)
	
	*GadgetData\ThemeData = *ThemeData
	InitializeObject(Sequencer)
	
	With *GadgetData
		\VT\GetGadgetState = @Default_GetState()
		\VT\SetGadgetState = @Sequencer_SetState()
		\VT\AddGadgetItem3 = @Sequencer_AddItem()
		\VT\RemoveGadgetItem = @Sequencer_RemoveItem()
		\VT\CountGadgetItems = @Sequencer_CountItem()
		\VT\ClearGadgetItemList = @Sequencer_ClearItems()
		\VT\GetGadgetItemText = @Sequencer_GetItemText()
		\VT\SetGadgetItemText = @Sequencer_SetItemText()
		\VT\GetGadgetItemData = @Sequencer_GetItemData()
		\VT\SetGadgetItemData = @Sequencer_SetItemData()
		\VT\GetGadgetItemState = @Sequencer_GetItemState()
		\VT\SetGadgetItemState = @Sequencer_SetItemState()
		\VT\GetGadgetItemAttribute2 = @Sequencer_GetItemAttribute()
		\VT\SetGadgetItemAttribute2 = @Sequencer_SetItemAttribute()
		\VT\GetGadgetAttribute = @Sequencer_GetAttribute()
		\VT\SetGadgetAttribute = @Sequencer_SetAttribute()
		\VT\ResizeGadget = @Sequencer_Resize()
		\VT\FreeGadget = @Sequencer_Free()
		
		; Enable only the needed events
		\SupportedEvent[#MouseLeave] = #True
		\SupportedEvent[#MouseMove] = #True
		\SupportedEvent[#KeyDown] = #True
		\SupportedEvent[#LeftButtonDown] = #True
		\SupportedEvent[#LeftButtonUp] = #True
		\SupportedEvent[#RightButtonDown] = #True
		\SupportedEvent[#MouseWheel] = #True
		\SupportedEvent[#LostFocus] = #True
		
		\RedrawAll = #True
		
		\State = -1
		\HoverItem = -1
		\CurveHoverCurve = -1
		\LegendHover = -1
		\Duration = 10
		\Fitted = #True
		
		AllocateStructureX(\VScrollBar, ScrollBarData)
		ScrollBar_Meta(\VScrollBar, *ThemeData, -1, 0, 0, #Sequencer_TrackBarThickness, #Sequencer_TrackBarThickness, 0, 1, 1, #Gadget_Vertical | #Gadget_Meta)
		
		AllocateStructureX(\HScrollBar, ScrollBarData)
		ScrollBar_Meta(\HScrollBar, *ThemeData, -1, 0, 0, #Sequencer_TrackBarThickness, #Sequencer_TrackBarThickness, 0, 1, 1, #Gadget_Meta)
		
		Sequencer_LayoutMeta(*GadgetData)
	EndWith
EndProcedure

Procedure Sequencer(Gadget, x, y, Width, Height, Flags = #Default)
	Protected Result, *this.PB_Gadget, *GadgetData.SequencerData, *ThemeData
	
	Result = CanvasGadget(Gadget, x, y, Width, Height, #PB_Canvas_Keyboard)
	
	If Result
		CreateGadgetObject(SequencerData)
		Sequencer_Meta(*GadgetData, *ThemeData, Gadget, x, y, Width, Height, Flags)
		
		RedrawObject()
	EndIf
	
	ProcedureReturn Result
EndProcedure
