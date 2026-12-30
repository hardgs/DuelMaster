-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(71071546, "Orbital 7", function(c)
  c:trigger{ range = { "monster" }, description = "its ATK becomes 2000.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "flipped", "flip_summoned" } }) end, mandatory = true, event = { "flipped", "flip_summoned" }, operation = function(g) kit.op(g, { op = "setStat", sel = { t = "target" }, key = "atk", value = 2000 }) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
