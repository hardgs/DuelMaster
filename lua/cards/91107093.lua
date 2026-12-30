-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(91107093, "Electromagnetic Shield", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Destroy this card if you control a face-up Attack Position monster.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
