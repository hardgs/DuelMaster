-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(28754338, "Legendary Atlantean Tridon", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon 1 \"Poseidra, the Atlantean Dragon\" from your hand or Deck, then all monsters your opponent currently controls lose 300 ATK.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "poseidra, the atlantean dragon" } }, n = { min = 1, max = 99, all = true } }, pos = "attack" }) end }
end)
