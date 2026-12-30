-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(92755808, "Element Saurus", function(c)
  c:continuous{ stat = { atk = 500, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 500 ATK." }
  c:ignition{ range = { "monster" }, description = "Negate the effects of Effect Monsters destroyed by battle with this card.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
