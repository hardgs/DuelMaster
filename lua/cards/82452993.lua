-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(82452993, "Lone Wolf", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "That monster cannot be destroyed as a result of battle, and is unaffected by any of your opponent's monster effects.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "indestructible_battle", dur = "end_turn", both = false }) end }
end)
