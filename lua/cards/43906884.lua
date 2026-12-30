-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(43906884, "Blackwing - Boobytrap", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "inflict 1000 damage to your opponent and draw 1 card.", condition = function(g) return kit.check_cond(g, { t = "event", event = "destroyed", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) end }
end)
