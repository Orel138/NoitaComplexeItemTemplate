dofile_once("data/scripts/lib/utilities.lua")

-- Delays (in frames, 60 = 1 second) measured from the moment the item is thrown.
local time_buildup_start = 120   -- ~2.0s : glowing aura appears
local time_spawn         = 220   -- ~3.7s : the cabin and its contents appear

local entity_id = GetUpdatedEntityID()
local pos_x, pos_y = EntityGetTransform( entity_id )
local t = GameGetFrameNum()

local comp = get_variable_storage_component( entity_id, "throw_time" )
local throw_time = ComponentGetValue2( comp, "value_int" )

if throw_time < 0 then return end -- not thrown yet, do nothing

if t == throw_time + time_buildup_start then
	-- Buildup: a glowing aura, so the player knows something is coming. This uses
	-- the mod's OWN local image emitter (a recoloured copy of the game's
	-- safe_haven_buildup: blue sparks instead of green). See wiki chapter 6.
	local aura = EntityLoad( "mods/NoitaComplexeItemTemplate/files/items/effects/cabin_buildup.xml", pos_x, pos_y )
	EntityAddChild( entity_id, aura )
	GamePlaySound( "data/audio/Desktop/projectiles.snd", "player_projectiles/crumbling_earth/create", pos_x, pos_y )

elseif t == throw_time + time_spawn then
	-- Raise the cabin (a pixel scene painted into the world).
	GamePlaySound( "data/audio/Desktop/event_cues.bank", "event_cues/heart_fullhp/create", pos_x, pos_y )
	EntityLoad( "mods/NoitaComplexeItemTemplate/files/items/building.xml", pos_x, pos_y )

	-- Reward: healing bolts that bounce around inside, scaled to the player's
	-- max HP (about 60% of max HP total, spread over several bolts).
	local storage_comp = get_variable_storage_component( entity_id, "player_hp" )
	local hp = ComponentGetValue2( storage_comp, "value_float" ) * 0.6
	local projectile_count = math.floor( math.min( 20, hp * 3 ) ) -- cap for performance
	if projectile_count < 1 then projectile_count = 1 end
	hp = hp / projectile_count -- healing per bolt
	for i = 1, projectile_count do
		local x = pos_x + ProceduralRandom( pos_x, pos_y - i, -10, 10 )
		local y = pos_y + ProceduralRandom( pos_x + i, pos_y * 0.63, -8, 8 ) - 10
		local bolt = EntityLoad( "data/entities/projectiles/healshot_safe_haven.xml", x, y )
		local pcomp = EntityGetFirstComponent( bolt, "ProjectileComponent" )
		ComponentObjectSetValue2( pcomp, "damage_by_type", "healing", -hp )
	end

	-- Furniture: FOUR local pieces that ship with the mod
	-- (files/items/furniture/). Each is a physics prop whose sprite is also its
	-- physics shape (see furniture/chair.xml). They are spread along the cabin
	-- floor (the scene is 160 px wide, centred on the item). Move them, or add /
	-- remove pieces, to restyle the interior. y = pos_y - 8 is roughly floor level.
	local FURNITURE = "mods/NoitaComplexeItemTemplate/files/items/furniture/"
	EntityLoad( FURNITURE .. "dresser.xml", pos_x - 44, pos_y - 8 )
	EntityLoad( FURNITURE .. "tv.xml",      pos_x - 8,  pos_y - 8 )
	EntityLoad( FURNITURE .. "stool.xml",   pos_x + 18, pos_y - 8 )
	EntityLoad( FURNITURE .. "chair.xml",   pos_x + 44, pos_y - 8 )

	-- A treasure chest reward (a game entity; not one of the four furniture pieces).
	EntityLoad( "data/entities/buildings/chest_light.xml", pos_x - 2, pos_y - 6 )

	-- The item has done its job; remove it.
	EntityKill( entity_id )
end
