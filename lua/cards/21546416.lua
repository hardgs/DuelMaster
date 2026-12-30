-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(21546416, "Armed Dragon Thunder LV5", function(c)
  c:ignition{ range = { "monster" }, description = "send this card from the field to the GY, and if you do, Special Summon 1 Level 7 or lower \"Armed Dragon\" monster from your hand or Deck.", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "self" } }) end }
  c:ignition{ range = { "monster" }, description = "You can add 1 Level 5 or higher WIND Dragon monster from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Dragon", attribute = "WIND", levelMin = 5, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
