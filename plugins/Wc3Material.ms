
global NeoDexWc3MaterialTeamGlowTextures = #()
global NeoDexWc3MaterialTeamColors = #(color 255 3 3, color 0 66 255, color 28 230 185, color 84 0 129, color 255 252 0, color 254 138 14, color 32 192 0, color 229 91 176, color 149 150 151, color 126 191 241, color 16 98 70, color 78 42 4, color 40 40 40, color 40 40 40, color 40 40 40, color 40 40 40)
global NeoDexTeamColor = 1
fn NeoDexGetTeamGlowFiles =
(
	local dir = (getDir #maxRoot) + "maps\\Neodex\\TeamGlow\\"
	local files = getFiles (dir + "*.tga")
	sort files
	files
)

fn NeoDexGenerateTeamGlows =
(
	files = NeoDexGetTeamGlowFiles ()
	NeoDexWc3MaterialTeamGlowTextures = #()
	if files.count == 16 then
	(
		for f in files do
		(
			local tmp = BitmapTexture ()
			tmp.fileName = f
			tmp.coords.V_Tile = false
			tmp.coords.U_Tile = false
			tmp.monoOutput = 1
			append NeoDexWc3MaterialTeamGlowTextures tmp
		)
	)
)

try (
	NeoDexGenerateTeamGlows ()
)
catch (
	messageBox (
		"NeoDex couldn't load the team glows, you sure you installed the maps correctly? The teamglows should be in:\n" + \
		((getDir #maxRoot) + "maps\\Neodex\\TeamGlow\\")
	)
)

global NeoDexMaterials = #()

fn NeoDexUpdateTeamColor teamColor =
(
	if (teamcolor > 0 and teamcolor < 17) then
	(
		NeoDexTeamColor = teamcolor
		for m in NeoDexMaterials do
			m.retexture = m.retexture
	)
)

fn NeoDexResetMaterials = NeoDexMaterials = #()

callbacks.addScript #systemPreNew "NeoDexResetMaterials ()" id:#NeoDexMaterials
callbacks.addScript #systemPreReset "NeoDexResetMaterials ()" id:#NeoDexMaterials
callbacks.addScript #filePreOpen "NeoDexResetMaterials ()" id:#NeoDexMaterials

plugin material Warcraft3
name:"Warcraft 3"
classID:#(0x681a50f9, 0x2fae1330)
extends:Standard replaceUI:true version:4
(
	fn generateOpacity tex =
	(
		if classof tex == Bitmaptexture then
		(
			local tmp = copy tex
			tmp.monoOutput = 1
			tmp
		) else undefined
	)
	
	fn adjustMapping val =
	(
		case val of
		(
			1:
			(
				delegate.diffuseMap = this.texture
				delegate.opacityMap = this.opacityTexture
				local tmp = color 92 92 92
				delegate.Diffuse = tmp
				delegate.Ambient = tmp
			)
			2:
			(
				delegate.diffuseMap = undefined
				delegate.opacityMap = undefined
				delegate.Diffuse = NeoDexWc3MaterialTeamColors[NeoDexTeamColor]
				delegate.Ambient = NeoDexWc3MaterialTeamColors[NeoDexTeamColor]
			)
			3:
			(
				if (NeoDexWc3MaterialTeamGlowTextures.count == 16) then
				(
					delegate.diffuseMap = NeoDexWc3MaterialTeamGlowTextures[NeoDexTeamColor]
					delegate.opacityMap = NeoDexWc3MaterialTeamGlowTextures[NeoDexTeamColor]
				)
				else
				(
					delegate.diffuseMap = undefined
					delegate.opacityMap = undefined
				)
				local tmp = color 92 92 92
				delegate.Diffuse = tmp
				delegate.Ambient = tmp
			)
			default:
			(
				delegate.diffuseMap = undefined
				delegate.opacityMap = undefined
				local tmp = color 92 92 92
				delegate.Diffuse = tmp
				delegate.Ambient = tmp
			)
		)
	)
	
	fn adjustFilterMode val =
	(
		if val == 1 then delegate.opacityMapEnable = off 
		else
		(
			local tmp = delegate.opacityMap
			if tmp != undefined then
			(
				if val != 4 then
				(
					if tmp.monoOutput == 1 then
						delegate.opacityMapEnable = on
					else
						delegate.opacityMapEnable = off
				)
				else delegate.opacityMapEnable = on
			)
			else delegate.opacityMapEnable = off
		)
		if val == 4 then delegate.opacityType = 2 else delegate.opacityType = 0
	)
	
	fn adjustDelegate retexture filterMode =
	(
		adjustMapping retexture
		adjustFilterMode filterMode
	)
	
	local isLoading = false
	parameters main rollout:params
	(
		texture type:#texturemap ui:texturebutton
		opacityTexture type:#texturemap
		Alpha type:#float animatable:true default:100 ui:malpha
		filtermode type:#integer animatable:false default:1 ui:filterbuttons
		
		twosides type:#boolean animatable:false default:false ui:flag1
		unshaded type:#boolean animatable:false default:false ui:flag2
		unfogged type:#boolean animatable:false default:false ui:flag3
		unselectable type:#boolean animatable:false default:false ui:flag4
		NoDephTest type:#boolean animatable:false default:false ui:flag5
		NoDephSet type:#boolean animatable:false default:false ui:flag6
		unknown1 type:#boolean animatable:false default:false ui:flag7
		unknown2 type:#boolean animatable:false default:false ui:flag8
		
		retexture type:#integer animatable:false default:1 ui:assignReplaceable
		path type:#string animatable:false default:"" ui:Pather
		UseCColor type:#boolean animatable:false default:false ui:iscolored
		MatColor type:#color animatable:true default:[0,0,0] ui:theColor
		--col type:#color default:blue ui:col

		on Alpha set val do delegate.opacity = val
		
		on twosides set val do delegate.twoSided = val

		on texture set val do 
		(
			this.opacityTexture = generateOpacity this.texture
			adjustDelegate this.retexture this.filtermode
			if val != undefined and (not isLoading) then
			(
				if (delegate.diffuseMap != undefined) then
				(
					delegate.diffuseMap.coords.V_Tile = false
					delegate.diffuseMap.coords.U_Tile = false
				)
			)
			else isLoading = false
		)
		
		on retexture set val do
		(
			adjustDelegate val this.filtermode
		)
		
		on filtermode set val do
		(
			adjustFilterMode val
		)
		
		on UseCColor set val do delegate.useSelfIllumColor = val
		on MatColor set val do delegate.selfIllumColor = val
	)

	rollout params "Warcraft 3 Material"

	(
		--Flag Group
		GroupBox Flagroup "Flags" pos:[140,5] width:195 height:110
		checkbox flag1 "2-Sided" pos:[245, 30] --width:50 heigth:50
		checkbox flag2 "Unshaded" pos:[245, 50]
		checkbox flag3 "Unfogged" pos:[245, 70]
		checkbox flag4 "Unselectable" pos:[150, 30]
		checkbox flag5 "No Deph-Test" pos:[150, 50]
		checkbox flag6 "No Deph-Set" pos:[150, 70]
		checkbox flag7 "Unknown 1" pos:[150, 90]
		checkbox flag8 "Unknown 2" pos:[245, 90]
		
		--Texture Group
		GroupBox TextureGroup "Texture Settings" pos:[5,5] width:130 height:140
		mapbutton texturebutton "<<No Texture>>" tooltip:"Texture" pos:[10, 25] width:120
		dropdownlist assignReplaceable "Replaceable Texture:" items:#("None", "TeamColor", "TeamGlow", "TreeTexture") pos:[10, 50] width:120
		edittext Pather "Path: " labelOnTop:true pos:[10, 100] width:120
		--bitmap Tmap "Bitmap" width:128 height:128 align:#left offset:[-5, 20]
		
		--Filter Group
		GroupBox FilterGroup "FilterMode:" align:#left offset:[0, 10] width:130 height:130
		radiobuttons filterbuttons labels:#("None", "2 Color Alpha", "Blend", "Additive", "AddAlpha", "Modulate", "Modulate 2X") align:#left offset:[10, -120]
		
		spinner malpha "Alpha: " align:#right fieldwidth:45 offset:[-50,-100]
		checkbox iscolored "Constant Color" align:#right offset:[-50,0]
		colorpicker theColor "Color:" color:[0,0,0] modal:false align:#right offset:[-50,0]
			on iscolored changed state do
			(
				if state == true then theColor.visible = true else theColor.visible = false
			)
		--colorpicker col "Base color: " align:#center
	)
	
	on load do
	(
		isLoading = true
		append NeoDexMaterials this
	)
	
	on update do
	(
		if version == 2 then
		(
			this.unknown1 = false
			this.unknown2 = false
		)
	)
	
	on params reload do
	(
		theColor.visible = false
	)

	on create do
	(
		-- setup initial material
		append NeoDexMaterials this
		delegate.shaderType = 1 --Must be Blinn always
	)
)
