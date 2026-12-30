-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(44026393, "Mecha Phantom Beast Raiten", function(c)
  c:ignition{ range = { "monster" }, description = "You can discard 1 card;", cost = function(g) if kit.pay(g, { op = "discard", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "both", where = "deck", filter = { where = "field", who = "both", kind = "monster", race = "Beast", attribute = "WIND", names = { "mecha phantom beast token" }, level = 3, atk = 0, isToken = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
