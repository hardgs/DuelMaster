-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(33420078, "Plaguespreader Zombie", function(c)
  c:ignition{ range = { "grave" }, description = "You can place 1 card from your hand on the top of the Deck;", condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "grave" }) end, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "cards", who = "me", where = "hand", filter = { kind = "any" }, n = { min = 1, max = 1 } }, pos = "top" }) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
