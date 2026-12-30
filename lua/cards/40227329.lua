-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(40227329, "Go! - D/D/D Divine Zero King Rage", function(c)
  c:continuous{ props = { "indestructible_battle" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "Cannot be destroyed by battle, also you take no damage from battles involving this card." }
  c:continuous{ props = { "direct_attack" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card can attack directly." }
  c:continuous{ range = { "monster", "spell", "field" }, props = { "lock_all" }, description = "Your opponent cannot activate cards or effects in the Spell & Trap Zones." }
end)
