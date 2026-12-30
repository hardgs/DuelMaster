-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(27923575, "Boo-Boo Game", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "You take no battle damage from that battle.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "noBattleDamage", who = "me" }) end }
end)
