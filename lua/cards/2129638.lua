-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(2129638, "Blue-Eyes Twin Burst Dragon", function(c)
  c:continuous{ props = { "indestructible_battle" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "Cannot be destroyed by battle." }
  c:ignition{ range = { "monster" }, description = "You can banish that opponent's monster.", operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" } }) end }
end)
