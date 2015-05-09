
fn removeNeoDexMenu =
(
	fn CleanMenu m =
	(
		local n = m.numItems()
		for i = n to 1 by -1 do m.removeItemByPosition i
	)
	Main = menuMan.getMainMenuBar()
	local i = Main.numItems ()
	local nd
	for j = 1 to i do
	(
		local it = Main.getItem j
		if (it.getTitle ()) == "NeoDex" then
			nd = it
	)
	if nd != undefined then
		Main.removeItem nd
	local ndMenu = menuMan.findMenu "NeoDex"
	local ndMenu2 = menuMan.findMenu "Neodex Extra"
	if ndMenu2 != undefined then CleanMenu ndMenu2
	if ndMenu != undefined then CleanMenu ndMenu
	menuMan.updateMenuBar()
	local remove = queryBox (
		"The menu-unistanller has removed the menu from the toolbar. It may completely remove it from 3ds max, " + \
		"but you must make sure you didn't add the menu anywhere else. Removing the menu completely while being referenced" + \
		" may corrupt your 3dsmax/gmax installation.\n Would you like to fully remove it?"
	)
	if remove then
	(
		if ndMenu != undefined then menuMan.unRegisterMenu ndMenu
		if ndMenu2 != undefined then menuMan.unRegisterMenu ndMenu2
		menuMan.updateMenuBar()
	)
)

removeNeoDexMenu ()