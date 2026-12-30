-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(35884610, "U.A. Powered Jersey", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "It gains 1000 ATK and DEF, also if it battles an opponent's monster, any battle damage it inflicts to your opponent is doubled.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 1000, def = 0, dur = "permanent" }) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "attack_twice", dur = "end_turn" }) end }
  c:activate{ range = { "hand" }, description = "You can return this card to the hand.", operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)
