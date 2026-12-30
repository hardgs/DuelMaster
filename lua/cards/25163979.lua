-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25163979, "World Legacy's Nightmare", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You take no battle damage from attacks involving your co-linked monsters.", operation = function(g) kit.op(g, { op = "noBattleDamage", who = "me" }) end }
end)
