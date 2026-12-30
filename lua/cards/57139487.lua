-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(57139487, "Chain Disappearance", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Banish that monster(s) with 1000 or less ATK", operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" } }) end }
end)
