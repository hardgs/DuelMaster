-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(55553602, "Performapal Dramatic Theater", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can Special Summon 1 \"Odd-Eyes\" monster from your hand, Deck, or Graveyard.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "odd-eyes" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
