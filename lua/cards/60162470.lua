-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(60162470, "Zero Extra Link", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Destroy this card.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
