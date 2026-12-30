-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(10065487, "Branded Loss", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "shuffle them into the Deck(s), also, during the End Phase of this turn, each player can Special Summon 1 Fusion Monster that mentions \"Fallen of Albaz\" as material from their own Extra Deck.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "extra", who = "me", filter = { where = "extra", who = "me", kind = "monster", isFusion = true } }) end, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) end }
end)
