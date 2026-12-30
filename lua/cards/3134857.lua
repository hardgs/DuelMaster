-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(3134857, "Orcustrion", function(c)
  c:ignition{ range = { "monster" }, description = "shuffle them into the Deck, and if you do, the ATK/DEF of any linked monster(s) your opponent currently controls become 0, also their effects are negated.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 3, max = 3 }, where = "banished", who = "me", filter = { where = "banished", who = "me", kind = "monster", race = "Machine" } }) end, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) end }
end)
