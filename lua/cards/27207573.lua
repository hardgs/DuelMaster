-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(27207573, "Infestation Tool", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "it gains 800 ATK until the End Phase.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 800, def = 0, dur = "permanent" }) end }
end)
