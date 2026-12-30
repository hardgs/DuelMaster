-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(81524977, "Seed Cannon", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can send this card to the Graveyard to inflict 500 damage to your opponent for each Plant Counter on it.", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "self" } }) end }
end)
