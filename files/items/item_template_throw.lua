dofile_once("data/scripts/lib/utilities.lua")

-- Called once, when the player throws the item (script_throw_item).
function throw_item( from_x, from_y, to_x, to_y )
	local entity_id = GetUpdatedEntityID()

	-- Turn on the components tagged "enabled_on_throw" (the spark emitter).
	EntitySetComponentsWithTagEnabled( entity_id, "enabled_on_throw", true )

	-- Remember the frame we were thrown on, for item_template_spawn.lua.
	local storage_comp = get_variable_storage_component( entity_id, "throw_time" )
	ComponentSetValue2( storage_comp, "value_int", GameGetFrameNum() )

	-- Remember the player's max HP, to scale the healing reward.
	local hp = 4.0
	local player = EntityGetClosestWithTag( from_x, from_y, "player_unit" )
	if player ~= nil then
		component_read( EntityGetFirstComponent( player, "DamageModelComponent" ), { max_hp = 4.0 }, function( comp )
			hp = comp.max_hp
		end )
	end
	storage_comp = get_variable_storage_component( entity_id, "player_hp" )
	ComponentSetValue2( storage_comp, "value_float", hp )
end
