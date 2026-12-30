-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(14212201, "Shadow Vampire", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 DARK \"Vampire\" monster from your hand or Deck, except \"Shadow Vampire\", but monsters you control cannot attack for the rest of this turn, except that Special Summoned monster.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", attribute = "DARK", names = { "vampire" }, exclude = "shadow vampire" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
