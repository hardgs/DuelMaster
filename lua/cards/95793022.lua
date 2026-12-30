-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(95793022, "World Chalice Guardragon Almarduke", function(c)
  c:continuous{ props = { "attack_all" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card can attack all monsters your opponent controls once each." }
  c:ignition{ range = { "monster" }, description = "destroy that opponent's monster", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
