-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(85541675, "Karakuri Anatomy", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can send this card from the field to the Graveyard to draw 1 card for each Karakuri Counter on this card.", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "self" } }) end }
end)
