-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(79718768, "Out of the Blue", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Destroy this card if your opponent activates a card or effect that targets a card(s) in the Graveyard.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
