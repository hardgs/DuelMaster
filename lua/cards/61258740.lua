-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(61258740, "Sea Lord's Amulet", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Send this card to the Graveyard during your opponent's 3rd End Phase after activation.", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "self" } }) end }
end)
