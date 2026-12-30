-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(31467372, "Everliving Underworld Cannon", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Inflict 800 damage to your opponent.", condition = function(g) return kit.check_cond(g, { t = "event", event = "special_summoned", who = "me" }) end, operation = function(g) kit.op(g, { op = "damage", n = 800, who = "opponent" }) end }
end)
