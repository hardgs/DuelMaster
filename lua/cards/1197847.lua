-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(1197847, "Phantasm Spiral Wave", function(c)
  c:activate{ range = { "hand" }, description = "You can Special Summon 1 \"Phantasm Spiral Dragon\" from your hand, Deck, or Graveyard, and equip it with this card, then if they have any", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "phantasm spiral dragon" } }, n = { min = 1, max = 1 } }, pos = "attack" }) kit.op(g, { op = "discardRandom", n = 1, who = "opponent" }) end }
end)
