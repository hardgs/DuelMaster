-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(20508881, "Radiant Typhoon Vision", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Draw 2 cards, then if you have a \"Radiant Typhoon\" card or a Quick-Play Spell in your hand", condition = function(g) return kit.check_cond(g, { t = "event", event = { "destroyed", "battle_destroyed" } }) end, operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)
