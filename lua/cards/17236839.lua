-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17236839, "Flash Fusion", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Destroy it during the End Phase.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
