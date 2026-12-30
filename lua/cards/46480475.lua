-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(46480475, "Discord", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Send this card to the Graveyard during your 3rd End Phase after activation.", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "self" } }) end }
end)
