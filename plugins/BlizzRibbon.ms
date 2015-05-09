plugin simpleManipulator BlizRibbon
    name:"BlizRibbon"
    classID:#(0x179527d0, 0x1c217376)
    category:"Warcraft 3 Systems"
(
    -- Set the yellow and red colors for the gizmo
    local greenColor =  colorMan.getColor #manipulatorsActive
    --local redColor =    colorMan.getColor #manipulatorsSelected
    local whiteColor = color 255 255 255
	
	local apos = point3 0 0 0
	local bpos = point3 0 0 0
	
	local bugfixer = undefined
	--local RIBposition
	
	rollout paramRollout "Parameters" width:162 height:300
	(
		groupBox grp1 "Ribbon Parameters" pos:[3,4] width:155 height:288
		spinner spn1 "" pos:[83,23] width:69 height:16 range:[0,10000,20] 
		spinner spn2 "" pos:[83,43] width:69 height:16 range:[0,10000,20] 
		spinner spn3 "" pos:[83,63] width:69 height:16 range:[0,1000,10] type:#integer scale:1 
		spinner spn4 "" pos:[83,83] width:69 height:16 range:[0,100000,2] scale:0.1 
		spinner spn5 "" pos:[83,103] width:69 height:16 range:[-10000,10000,0] type:#float 
		label lbl1 "Above: " pos:[10,23] width:73 height:16
		label lbl2 "Below:" pos:[10,43] width:73 height:16
		label lbl3 "Edges/Sec: " pos:[10,63] width:73 height:16
		label lbl4 "Edge Life: " pos:[10,83] width:73 height:16
		label lbl5 "Gravity: " pos:[10,103] width:73 height:16
		spinner spn6 "" pos:[83,128] width:69 height:16 range:[1,1000,1] type:#integer scale:1 
		spinner spn7 "" pos:[83,148] width:69 height:16 range:[1,1000,1] type:#integer scale:1 
		spinner spn8 "" pos:[83,168] width:69 height:16 range:[0,100000,1] type:#integer scale:1
		label lbl6 "Texture Rows: " pos:[10,128] width:73 height:16
		label lbl7 "Texture Cols: " pos:[10,148] width:73 height:16
		label lbl8 "Texture Slot: " pos:[10,168] width:73 height:16
		label lbl9 "Vertex Color:" pos:[10,191] width:73 height:16
		colorPicker cp1 "" pos:[83,192] width:69 height:17 color:(color 0 0 0) title:""
		label lbl10 "Vertex Alpha:" pos:[10,213] width:73 height:16
		spinner spn9 "" pos:[83,213] width:69 height:16 range:[0,1,1] type:#float scale:0.01
		label lbl11 "Material:" pos:[10,238] width:73 height:16
		materialButton btn1 "None" pos:[15,256] width:128 height:24
	)
	
    parameters main rollout:paramRollout
    ( 
         above      type:#float   animatable:true  ui:spn1  default: 20.0
		 on above  set val do
		 (
         	if ((val < 0)) then this.above = 0.0
			apos.x = above
	   	 )
		 
         below      type:#float   animatable:true  ui:spn2  default: 20.0
		 on below  set val do
		 (
         	if ((val < 0)) then this.below = 0.0
			 bpos.x = below
	   	 )

         -- The min and max values for the slider
		emission     type:#integer   animatable:false  ui:spn3    default: 10
        life     type:#float   animatable:false  ui:spn4    default: 2.0
		gravity     type:#float   animatable:false  ui:spn5    default: 0.0
		rows type:#integer   animatable:false  ui:spn6    default: 1
		columns type:#integer   animatable:false  ui:spn7    default: 1
		slots type:#integer   animatable:true  ui:spn8    default: 0
		vertexcolor type:#color animatable:true ui:cp1 default:[0,0,0]
		alpha type:#float animatable:true ui:spn9 default:1.0
		rmaterial type:#material animatable:false ui:btn1
		matid type:#integer animatable:false
    )

    -- The rollout for the slider parameters
    -- This manipualtor manipulates itself
    -- on canManipulate target  return (classOf target) == sliderManipulator
    -- Creation mouse procedure
tool create
(
on mousePoint click do
   (
		case click of
			 (
				1:
				 (
					nodeTM.translation = gridPoint
					 #stop
				 )
              )
    )
)

    -- Create the manipulator gizmos.
    on updateGizmos do
    (
        this.clearGizmos()
        -- If this is not a stand-alone manip, get values from the manip target
		apos.x = this.above
		bpos.x = this.below
		this.addGizmoMarker #xMarker  [0,0,0] 0 greenColor whiteColor
		giz = manip.makeGizmoShape()
		giz.startNewLine()
		giz.addpoint  [0,0,0]
		giz.addpoint apos
		giz2 = manip.makeGizmoShape()
		giz2.startNewLine()
		giz2.addpoint  [0,0,0]
		giz2.addpoint (bpos*(-1))
		this.addGizmoShape giz 0 greenColor whiteColor
		this.addGizmoShape giz2 0 greenColor whiteColor
	)
	--on postCreate do move this RIBposition
)