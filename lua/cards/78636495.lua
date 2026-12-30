-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(78636495, "Slate Warrior", function(c)
  c:trigger{ range = { "monster" }, description = "This card gains 500 ATK and DEF.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "flipped", "flip_summoned" } }) end, event = { "flipped", "flip_summoned" }, operation = function(g) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 500, def = 0, dur = "permanent" }) end }
end)
