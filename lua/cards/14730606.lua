-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(14730606, "Ivy Shackles", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Draw 1 card.", condition = function(g) return kit.check_cond(g, { t = "event", event = { "destroyed", "battle_destroyed" } }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
