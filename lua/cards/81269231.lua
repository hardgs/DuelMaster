-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(81269231, "Ancient Gear Hydra", function(c)
  c:ignition{ range = { "monster" }, description = "You can banish that opponent's monster.", operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" } }) end }
end)
