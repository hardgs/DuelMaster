-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(10389794, "Doom Donuts", function(c)
  c:trigger{ range = { "monster" }, description = "Destroy all face-up monsters on the field with an original ATK or DEF of 0.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "flipped", "flip_summoned" } }) end, event = { "flipped", "flip_summoned" }, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { where = "field", who = "both", kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } }) end }
end)
