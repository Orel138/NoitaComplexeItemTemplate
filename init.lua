dofile_once( "data/scripts/lib/utilities.lua" )

-- init.lua
-- This script initializes the NoitaComplexeItemTemplate mod

local MOD_ID = "NoitaComplexeItemTemplate"
local ITEM_FILE = "mods/" .. MOD_ID .. "/files/items/item_template.xml"

-- 1. Register the item's display name and description, otherwise the UI shows
--    the raw "$item_itemtemplate" keys.
local content = ModTextFileGetContent( "data/translations/common.csv" )
content = content .. [[
item_itemtemplate,Pocket Cabin,,,,,,,,,,,,,
item_description_itemtemplate,Throw it and wait: it raises a cosy cabin with furniture and healing bolts.,,,,,,,,,,,,,
]]
content = content:gsub( "\r", "" )
content = content:gsub( "\n+", "\n" )
ModTextFileSetContent( "data/translations/common.csv", content )

-- 2. Give the player one copy of the item to try, next to the spawn point.
function OnPlayerSpawned( player_entity )
	local x, y = EntityGetTransform( player_entity )
	EntityLoad( ITEM_FILE, x + 12, y )
end
