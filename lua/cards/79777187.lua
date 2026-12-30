-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(79777187, "Bubble Barrier", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You take no battle damage from attacks involving \"Performapal\" and \"Performage\" monsters you control.", operation = function(g) kit.op(g, { op = "noBattleDamage", who = "me" }) end }
end)
