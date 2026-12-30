-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(90835938, "Starry Night, Starry Dragon", function(c)
  c:trigger{ range = { "monster" }, description = "destroy it.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "normal_summoned", "special_summoned" } }) end, event = { "normal_summoned", "special_summoned" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:continuous{ props = { "indestructible_battle" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "Cannot be destroyed by battle with a DARK monster, or by a DARK monster's effects." }
  c:ignition{ range = { "monster" }, description = "You can banish that opponent's monster until the End Phase, also this card can make a second attack in a row.", operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" } }) end }
end)
