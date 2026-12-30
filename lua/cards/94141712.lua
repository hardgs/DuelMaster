-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94141712, "Armed Dragon Thunder LV7", function(c)
  c:ignition{ range = { "monster" }, description = "send this card from the field to the GY, and if you do, Special Summon 1 Level 10 or lower \"Armed Dragon\" monster from your hand or Deck.", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "self" } }) end }
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Armed Dragon\" card from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "armed dragon" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
