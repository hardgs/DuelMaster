-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(42878636, "Ancient Gear Hunting Hound", function(c)
  c:trigger{ range = { "monster" }, description = "Inflict 600 damage to your opponent.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "normal_summoned" } }) end, mandatory = true, event = "normal_summoned", operation = function(g) kit.op(g, { op = "damage", n = 600, who = "opponent" }) end }
end)
