-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(27143874, "Dino-Sewing", function(c)
  c:continuous{ props = { "indestructible_battle" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "Cannot be destroyed by battle." }
  c:quick{ range = { "monster" }, speed = 2, description = "This card gains 1000 ATK and DEF.", condition = function(g) return kit.check_cond(g, { t = "chain" }) end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 1000, def = 0, dur = "permanent" }) end }
end)
