-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(42444868, "Rebirth of Parshath", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "discard 1 card and pay 1000 LP;", cost = function(g) if kit.pay(g, { op = "discard", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) end }
  c:activate{ description = "you can Special Summon 1 \"Parshath\" monster from your Deck or Extra Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "parshath" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
