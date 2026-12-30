-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(58995660, "Early Palm Gets the Win", function(c)
  c:ignition{ range = { "monster" }, description = "It loses 500 ATK, also it is unaffected by activated Spell/Trap effects, except \"Early Palm Gets the Win\".", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = -500, def = 0, dur = "end_turn" }) end }
  c:ignition{ range = { "monster" }, description = "It gains 1000 ATK, also it can make up to 2 attacks on monsters during each Battle Phase.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 1000, def = 0, dur = "permanent" }) end }
end)
