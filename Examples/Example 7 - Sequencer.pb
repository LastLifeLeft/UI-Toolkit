DeclareModule EnableSequencer :: EndDeclareModule
Module EnableSequencer :: EndModule

IncludeFile "../Library/UI-Toolkit.pbi"

#Timer = 1
#Duration = 8
#Samples = 241

Structure Key
	*Mark
	Value.d
EndStructure

Global Window, Sequencer, Status, PlayButton, CurveButton
Global Playing, LastTick
Global NewList Keys.Key()

Enumeration
	#Row_Hero
	#Row_Camera
	#Row_Dialogue
	#Row_Events
EndEnumeration

Procedure SetStatus(Text.s)
	SetGadgetText(Status, Text)
EndProcedure

Procedure AddKey(Row, Channel, Time.d, Value.d)
	AddElement(Keys())
	Keys()\Value = Value
	Keys()\Mark = UITK::AddSequencerMark(Sequencer, Row, Channel, Time, "", @Keys())
EndProcedure

Procedure.d ValueAt(Row, Channel, Time.d)
	Protected i, Count = UITK::CountSequencerMarks(Sequencer, Row, Channel), *Mark, *Key.Key
	Protected.d MarkTime, PreviousTime, PreviousValue, Ratio
	
	For i = 0 To Count - 1
		*Mark = UITK::GetSequencerMark(Sequencer, Row, Channel, i)
		*Key = UITK::GetSequencerMarkAttribute(Sequencer, *Mark, UITK::#Attribute_SequencerMark_Data)
		MarkTime = UITK::GetSequencerMarkTime(Sequencer, *Mark)
		
		If Time <= MarkTime
			If i = 0 Or MarkTime = PreviousTime
				ProcedureReturn *Key\Value
			EndIf
			Ratio = (Time - PreviousTime) / (MarkTime - PreviousTime)
			Ratio = Ratio * Ratio * (3 - 2 * Ratio)
			ProcedureReturn PreviousValue + (*Key\Value - PreviousValue) * Ratio
		EndIf
		
		PreviousTime = MarkTime
		PreviousValue = *Key\Value
	Next
	
	ProcedureReturn PreviousValue
EndProcedure

Procedure RebuildCurves()
	Protected Channel, i, Curve, Band, *Mark, *Key.Key, Color
	Protected Dim Samples.d(#Samples - 1)
	
	UITK::ClearSequencerCurves(Sequencer, "No keys")
	Band = UITK::AddSequencerBand(Sequencer, "Hero position", "px")
	
	For Channel = 0 To 1
		If UITK::CountSequencerMarks(Sequencer, #Row_Hero, Channel) = 0
			Continue
		EndIf
		
		For i = 0 To #Samples - 1
			Samples(i) = ValueAt(#Row_Hero, Channel, i * #Duration / (#Samples - 1.0))
		Next
		
		If Channel = 0
			Color = RGB($65, $AC, $FF)
		Else
			Color = RGB($39, $DA, $8A)
		EndIf
		
		Curve = UITK::AddSequencerCurve(Sequencer, Band, Mid("XY", Channel + 1, 1), Color, 0, #Duration / (#Samples - 1.0), #Samples, @Samples())
		
		For i = 0 To UITK::CountSequencerMarks(Sequencer, #Row_Hero, Channel) - 1
			*Mark = UITK::GetSequencerMark(Sequencer, #Row_Hero, Channel, i)
			*Key = UITK::GetSequencerMarkAttribute(Sequencer, *Mark, UITK::#Attribute_SequencerMark_Data)
			UITK::AddSequencerCurvePoint(Sequencer, Curve, UITK::GetSequencerMarkTime(Sequencer, *Mark), *Key\Value, *Key)
		Next
	Next
EndProcedure

Procedure Play(State)
	Playing = State
	If Playing
		LastTick = ElapsedMilliseconds()
		AddWindowTimer(Window, #Timer, 16)
		SetGadgetText(PlayButton, "Pause")
	Else
		RemoveWindowTimer(Window, #Timer)
		SetGadgetText(PlayButton, "Play")
	EndIf
EndProcedure

; The playhead is the host's to move: the gadget only reports the user dragging it.
Procedure Handler_Timer()
	Protected Now = ElapsedMilliseconds()
	Protected.d Time = UITK::GetSequencerPlayhead(Sequencer) + (Now - LastTick) * 0.001, Start, Finish
	
	LastTick = Now
	
	If Not UITK::GetSequencerPlayRange(Sequencer, @Start, @Finish)
		Start = 0
		Finish = UITK::GetSequencerDuration(Sequencer)
	EndIf
	
	If Time >= Finish
		If GetGadgetAttribute(Sequencer, UITK::#Attribute_Sequencer_Looping)
			Time = Start
		Else
			Time = Finish
			Play(#False)
		EndIf
	EndIf
	
	UITK::SetSequencerPlayhead(Sequencer, Time)
	SetStatus("Playing - " + StrD(Time, 2) + " s, hero at " + Str(ValueAt(#Row_Hero, 0, Time)) + ", " + Str(ValueAt(#Row_Hero, 1, Time)))
EndProcedure

Procedure Handler_Play()
	Protected.d Start, Finish
	
	; At the end already: start over
	If Not Playing
		If Not UITK::GetSequencerPlayRange(Sequencer, @Start, @Finish)
			Start = 0
			Finish = UITK::GetSequencerDuration(Sequencer)
		EndIf
		If UITK::GetSequencerPlayhead(Sequencer) >= Finish
			UITK::SetSequencerPlayhead(Sequencer, Start)
		EndIf
	EndIf
	
	Play(Bool(Not Playing))
EndProcedure

Procedure Handler_Loop()
	SetGadgetAttribute(Sequencer, UITK::#Attribute_Sequencer_Looping, Bool(Not GetGadgetAttribute(Sequencer, UITK::#Attribute_Sequencer_Looping)))
EndProcedure

Procedure Handler_Curves()
	Protected State = Bool(Not GetGadgetAttribute(Sequencer, UITK::#Attribute_Sequencer_CurveMode))
	
	If State
		RebuildCurves()
	EndIf
	
	SetGadgetAttribute(Sequencer, UITK::#Attribute_Sequencer_CurveMode, State)
	
	If State
		SetGadgetText(CurveButton, "Show rows")
		SetStatus("Drag a diamond; click the legend to hide a curve.")
	Else
		SetGadgetText(CurveButton, "Show curves")
	EndIf
EndProcedure

Procedure Handler_Add()
	Protected Row = GetGadgetState(Sequencer)
	Protected.d Time = UITK::GetSequencerPlayhead(Sequencer)
	
	Select Row
		Case #Row_Hero
			AddKey(Row, 0, Time, ValueAt(Row, 0, Time))
			AddKey(Row, 1, Time, ValueAt(Row, 1, Time))
			SetGadgetItemAttribute(Sequencer, Row, UITK::#Attribute_Sequencer_Folded, #False)
		Case #Row_Camera
			UITK::AddSequencerMark(Sequencer, Row, 0, Time, "New shot")
			SetGadgetItemAttribute(Sequencer, Row, UITK::#Attribute_Sequencer_Folded, #False)
		Case #Row_Dialogue
			Define *Mark = UITK::AddSequencerMark(Sequencer, Row, -1, Time, "New line")
			UITK::SetSequencerMarkAttribute(Sequencer, *Mark, UITK::#Attribute_SequencerMark_Length, 800)
		Case #Row_Events
			UITK::AddSequencerMark(Sequencer, Row, -1, Time, "Event")
		Default
			SetStatus("Pick a row first")
			ProcedureReturn
	EndSelect
	
	RebuildCurves()
EndProcedure

Procedure DeleteSelection()
	Protected *Mark, *Key.Key, Count
	
	While UITK::CountSelectedSequencerMarks(Sequencer)
		*Mark = UITK::SelectedSequencerMark(Sequencer)
		*Key = UITK::GetSequencerMarkAttribute(Sequencer, *Mark, UITK::#Attribute_SequencerMark_Data)
		UITK::RemoveSequencerMark(Sequencer, *Mark)
		
		If *Key
			ChangeCurrentElement(Keys(), *Key)
			DeleteElement(Keys())
		EndIf
		
		Count + 1
	Wend
	
	RebuildCurves()
	SetStatus(Str(Count) + " mark(s) deleted")
EndProcedure

Procedure Handler_Sequencer()
	Protected.d Start, Finish, Value
	Protected Row, *Key.Key, *Mark
	
	Select EventType()
		Case #PB_EventType_Change
			Row = GetGadgetState(Sequencer)
			If Row > -1
				SetStatus("Row: " + GetGadgetItemText(Sequencer, Row))
			EndIf
			
		Case UITK::#EventType_SequencerRows
			Define i, Picked
			For i = 0 To CountGadgetItems(Sequencer) - 1
				If GetGadgetItemState(Sequencer, i)
					Picked + 1
				EndIf
			Next
			SetStatus(Str(Picked) + " row(s) picked")
			
		Case UITK::#EventType_SequencerPlayhead
			SetStatus("Playhead at " + StrD(EventData() * 0.001, 2) + " s")
			
		Case UITK::#EventType_SequencerSelect
			SetStatus(Str(UITK::CountSelectedSequencerMarks(Sequencer)) + " mark(s) selected")
			
		Case UITK::#EventType_SequencerMove
			*Mark = UITK::SelectedSequencerMark(Sequencer)
			SetStatus("Moved to " + StrD(UITK::GetSequencerMarkTime(Sequencer, *Mark), 2) + " s")
			RebuildCurves()
			
		Case UITK::#EventType_SequencerMarkLength
			*Mark = EventData()
			SetStatus(UITK::GetSequencerMarkText(Sequencer, *Mark) + " now lasts " + StrD(UITK::GetSequencerMarkAttribute(Sequencer, *Mark, UITK::#Attribute_SequencerMark_Length) * 0.001, 2) + " s")
			
		Case UITK::#EventType_SequencerRange
			Row = EventData()
			If UITK::GetSequencerRange(Sequencer, Row, @Start, @Finish)
				SetStatus(GetGadgetItemText(Sequencer, Row) + " runs from " + StrD(Start, 2) + " to " + StrD(Finish, 2) + " s")
			EndIf
			
		Case UITK::#EventType_SequencerPlayRange
			If UITK::GetSequencerPlayRange(Sequencer, @Start, @Finish)
				SetStatus("Play range: " + StrD(Start, 2) + " to " + StrD(Finish, 2) + " s")
			Else
				SetStatus("Play range cleared")
			EndIf
			
		Case UITK::#EventType_SequencerFold
			Row = EventData()
			SetStatus(GetGadgetItemText(Sequencer, Row) + " folded: " + Str(GetGadgetItemAttribute(Sequencer, Row, UITK::#Attribute_Sequencer_Folded)))
			
		Case UITK::#EventType_SequencerCurveMove
			*Key = UITK::GetSequencerCurveDrag(Sequencer, @Start, @Value, #Null)
			If *Key
				*Key\Value = Value
				UITK::SetSequencerMarkTime(Sequencer, *Key\Mark, Start)
				RebuildCurves()
				SetStatus("Key set to " + Str(Value) + " px at " + StrD(Start, 2) + " s")
			EndIf
			
		Case UITK::#EventType_SequencerDelete
			DeleteSelection()
	EndSelect
EndProcedure

Window = UITK::Window(#PB_Any, 0, 0, 900, 470, "UI Toolkit : Sequencer", UITK::#DarkMode | UITK::#Window_CloseButton | UITK::#Window_ScreenCentered | UITK::#HAlignCenter)

Sequencer = UITK::Sequencer(#PB_Any, 20, 20, 860, 300, UITK::#Border)

PlayButton = UITK::Button(#PB_Any, 20, 332, 100, 30, "Play", UITK::#Border)
BindGadgetEvent(PlayButton, @Handler_Play(), #PB_EventType_Change)

Button = UITK::Button(#PB_Any, 128, 332, 100, 30, "Loop", UITK::#Border | UITK::#Button_Toggle)
BindGadgetEvent(Button, @Handler_Loop(), #PB_EventType_Change)

Button = UITK::Button(#PB_Any, 236, 332, 140, 30, "Add at playhead", UITK::#Border)
BindGadgetEvent(Button, @Handler_Add(), #PB_EventType_Change)

CurveButton = UITK::Button(#PB_Any, 384, 332, 120, 30, "Show curves", UITK::#Border)
BindGadgetEvent(CurveButton, @Handler_Curves(), #PB_EventType_Change)

Status = UITK::Label(#PB_Any, 520, 332, 360, 30, "", UITK::#HAlignLeft | UITK::#VAlignCenter)

UITK::Label(#PB_Any, 20, 376, 860, 20, "Ruler: drag to scrub, shift+drag to set a play range. Wheel scrolls, ctrl+wheel zooms, shift+wheel pans.", UITK::#HAlignLeft)
UITK::Label(#PB_Any, 20, 396, 860, 20, "Marks: click or box select (ctrl / shift adds), drag to retime, Delete removes, Escape lets go.", UITK::#HAlignLeft)
UITK::Label(#PB_Any, 20, 416, 860, 20, "Drag the end of a dialogue line to resize it, or the knobs under Hero and Camera to trim their range.", UITK::#HAlignLeft)
UITK::Label(#PB_Any, 20, 436, 860, 20, "Ctrl+click a row name to pick several rows.", UITK::#HAlignLeft)

UITK::SetSequencerDuration(Sequencer, #Duration)
SetGadgetAttribute(Sequencer, UITK::#Attribute_Sequencer_FrameRate, 30)	; drags snap to this

AddGadgetItem(Sequencer, -1, "Hero")
AddGadgetItem(Sequencer, -1, "Camera")
AddGadgetItem(Sequencer, -1, "Dialogue")
AddGadgetItem(Sequencer, -1, "Events")

SetGadgetItemText(Sequencer, #Row_Hero, "actor", 1)
SetGadgetItemText(Sequencer, #Row_Camera, "main", 1)
SetGadgetItemText(Sequencer, #Row_Events, "Nothing here yet - add one at the playhead", 2)

UITK::AddSequencerChannel(Sequencer, #Row_Hero, "Position X")
UITK::AddSequencerChannel(Sequencer, #Row_Hero, "Position Y")

AddKey(#Row_Hero, 0, 0.5, 40)
AddKey(#Row_Hero, 0, 2, 320)
AddKey(#Row_Hero, 0, 4.5, 260)
AddKey(#Row_Hero, 0, 7, 600)
AddKey(#Row_Hero, 1, 0.5, 200)
AddKey(#Row_Hero, 1, 2, 120)
AddKey(#Row_Hero, 1, 5, 380)
AddKey(#Row_Hero, 1, 7, 200)

UITK::SetSequencerRange(Sequencer, #Row_Hero, 0.5, 7)

UITK::AddSequencerChannel(Sequencer, #Row_Camera, "Shot", UITK::#Sequencer_Bars)
UITK::AddSequencerMark(Sequencer, #Row_Camera, 0, 0, "Establishing")
Define *Mark = UITK::AddSequencerMark(Sequencer, #Row_Camera, 0, 2.5, "Close up")
UITK::SetSequencerMarkAttribute(Sequencer, *Mark, UITK::#Attribute_SequencerMark_Color, RGB($FF, $0F, $84))
*Mark = UITK::AddSequencerMark(Sequencer, #Row_Camera, 0, 5, "Handheld")
UITK::SetSequencerMarkAttribute(Sequencer, *Mark, UITK::#Attribute_SequencerMark_Period, 500)
UITK::SetSequencerRange(Sequencer, #Row_Camera, 0, #Duration)

SetGadgetItemAttribute(Sequencer, #Row_Dialogue, UITK::#Attribute_Sequencer_FlagBars, #True)
*Mark = UITK::AddSequencerMark(Sequencer, #Row_Dialogue, -1, 1, "Hello there")
UITK::SetSequencerMarkAttribute(Sequencer, *Mark, UITK::#Attribute_SequencerMark_Length, 1500)
*Mark = UITK::AddSequencerMark(Sequencer, #Row_Dialogue, -1, 4, "We should go")
UITK::SetSequencerMarkAttribute(Sequencer, *Mark, UITK::#Attribute_SequencerMark_Length, 2000)

SetGadgetItemAttribute(Sequencer, #Row_Hero, UITK::#Attribute_Sequencer_Folded, #False)
SetGadgetItemAttribute(Sequencer, #Row_Camera, UITK::#Attribute_Sequencer_Folded, #False)

SetGadgetState(Sequencer, #Row_Hero)
UITK::SetSequencerPlayhead(Sequencer, 1.5)
SetStatus("Ready")

BindGadgetEvent(Sequencer, @Handler_Sequencer())
BindEvent(#PB_Event_Timer, @Handler_Timer(), Window)

Repeat
	If WaitWindowEvent() = #PB_Event_CloseWindow
		End
	EndIf
ForEver

; IDE Options = PureBasic 6.50 (Windows - x64)
; CursorPosition = 324
; FirstLine = 55
; Folding = DA9
; EnableXP
; DPIAware