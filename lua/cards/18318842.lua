-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(18318842, "Abyss Soldier", function(c)
  c:ignition{ range = { "monster" }, description = "You can discard 1 WATER monster to the Graveyard to target 1 card on the field;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "discard", n = 1, filter = { where = "grave", who = "both", kind = "monster", attribute = "WATER" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
