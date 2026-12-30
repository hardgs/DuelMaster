-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(88901771, "Skilled Blue Magician", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "Special Summon 1 \"Gaia The Fierce Knight\" monster from your hand, Deck, or Graveyard.", condition = function(g) return kit.check_cond(g, { t = "chain", kind = "spell" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "gaia the fierce knight" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
