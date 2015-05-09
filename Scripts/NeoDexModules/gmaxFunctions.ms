-- This functions are just remakes of natives not found in gmax

fn deepCopy a =
(
	result = #()
	for b in a do
	(
		local c
		if classof b == Array then
			c = deepCopy b
		else
			c = copy b
		append result c
	)
	result
)

fn uppercase instring =
(  
    local upper, lower, outstring
    upper="ABCDEFGHIJKLMNOPQRSTUVWXYZ"
    lower="abcdefghijklmnopqrstuvwxyz" 
    outstring=copy instring 
    for i=1 to outstring.count do 
    (  j=findString lower outstring[i] 
        if (j != undefined) then outstring[i]=upper[j]
    ) 
    outstring
)

fn stricmp s s2 =
(
   if (uppercase s) == (uppercase s2) then 0 else 1
)
