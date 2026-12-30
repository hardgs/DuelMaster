-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(83928661, "Danger! Feets of Strength!", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "It gains 800 ATK/DEF.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 800, def = 800, dur = "permanent" }) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "indestructible_effect", dur = "end_turn", both = false }) end }
end)
