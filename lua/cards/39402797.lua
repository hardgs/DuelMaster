-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(39402797, "Trident Dragion", function(c)
  c:trigger{ range = { "monster" }, description = "destroy those targets, and if you do, for each destroyed card, this card gains 1 additional attack during each Battle Phase this turn.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, event = "special_summoned", target = function(g) return kit.target(g, { t = "target", n = { min = 0, max = 2 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
