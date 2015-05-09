plugin modifier Wc3VertexMod
name:"Wc3 Vertex Color" classID:#(0x234d68a2, 0x7204a141) 
extends:VertexPaint replaceUI:true version:1
( 
	parameters main rollout:params
	(
		vertexColor type:#color animatable:true ui:cp1 default:black
	)
	rollout params "SupaMod Parameters" width:160 height:69
	(
		colorPicker cp1 "" pos:[87,13] width:43 height:37 color:(color 0 0 155) title:"Choose a color"
		label lbl1 "VertexColor: " pos:[14,26] width:62 height:18
	)
)

