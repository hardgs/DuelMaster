-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70630741, "Rescue Warrior", function(c)
  c:continuous{ props = { "no_battle_damage" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "You take no Battle Damage from battles involving this card." }
end)
