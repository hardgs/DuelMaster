-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(81782376, "Dig of Destiny", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Draw 1 card.", condition = function(g) return kit.check_cond(g, { t = "event", event = "damage_dealt", who = "me" }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
