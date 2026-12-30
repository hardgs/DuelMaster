-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(48576971, "Necklace of Command", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Draw 1 card.", condition = function(g) return kit.check_cond(g, { t = "event", event = { "battle_destroyed" } }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
