-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(58153103, "Armed Dragon Thunder LV10", function(c)
  c:continuous{ props = { "indestructible_battle" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "Cannot be destroyed by battle." }
  c:quick{ range = { "monster" }, description = "You can send 1 card from your hand to the GY", operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
  c:ignition{ range = { "monster" }, description = "destroy it, and if you do, this card gains 1000 ATK.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
