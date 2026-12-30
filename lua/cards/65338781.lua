-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(65338781, "Skilled Red Magician", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "Special Summon 1 \"Archfiend\" monster from your hand, Deck, or Graveyard.", condition = function(g) return kit.check_cond(g, { t = "chain", kind = "spell" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "archfiend" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
