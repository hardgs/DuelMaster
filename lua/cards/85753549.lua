-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(85753549, "Mikazukinoyaiba, the Moon Fang Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon it, but place it on the bottom of the Deck when it leaves the field.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can discard 1 card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "discard", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Dragon", attribute = "DARK", level = 7, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
