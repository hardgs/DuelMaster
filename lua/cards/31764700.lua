-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(31764700, "Yubel - The Ultimate Nightmare", function(c)
  c:continuous{ props = { "indestructible_battle" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card cannot be destroyed by battle." }
  c:continuous{ props = { "no_battle_damage" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "You take no Battle Damage from battles involving this card." }
  c:ignition{ range = { "monster" }, description = "also destroy that monster.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
