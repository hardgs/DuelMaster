-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(36623431, "Iron Core of Koa'ki Meiru", function(c)
  c:activate{ range = { "hand" }, description = "you can add this card to your hand instead of drawing, and/or send 1 \"Koa'ki Meiru\" monster from your hand to your Graveyard to add this card to your hand.", operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)
