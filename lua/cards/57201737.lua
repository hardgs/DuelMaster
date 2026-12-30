-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(57201737, "Leodrake's Mane", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Its ATK becomes 3000, and its effects are negated, until the End Phase.", operation = function(g) kit.op(g, { op = "setStat", sel = { t = "target" }, key = "atk", value = 3000 }) end }
end)
