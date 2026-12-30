-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(40830387, "Ancient Gear Fist", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Destroy the monster it battled.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
