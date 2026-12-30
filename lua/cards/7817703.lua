-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(7817703, "Morphtronic Engine", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "destroy this card, and take damage equal to the original ATK of the equipped monster.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
