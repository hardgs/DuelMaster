-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94303232, "Prevention Star", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "That monster cannot attack or change its battle position.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "cannot_attack", dur = "end_turn" }) end }
end)
