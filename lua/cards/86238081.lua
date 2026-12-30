-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(86238081, "Odd-Eyes Raging Dragon", function(c)
  c:trigger{ range = { "monster" }, description = "It can make a second attack during each Battle Phase.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, mandatory = true, event = "special_summoned", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "attack_twice", dur = "end_turn" }) end }
end)
