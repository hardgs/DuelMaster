-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(51371017, "Princess of Tsurugi", function(c)
  c:trigger{ range = { "monster" }, description = "Inflict 500 damage to your opponent for each Spell and Trap Card on your opponent's side of the field.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "flipped", "flip_summoned" } }) end, event = { "flipped", "flip_summoned" }, operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)
