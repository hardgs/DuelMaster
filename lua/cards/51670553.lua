-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(51670553, "Soul Devouring Bamboo Sword", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Destroy this card during your second Standby Phase after activation.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
