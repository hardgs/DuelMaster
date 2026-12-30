-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(15185344, "Crowned Siclavee", function(c)
  c:ignition{ range = { "monster" }, description = "It gains 400 ATK.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 400, def = 0, dur = "permanent" }) end }
  c:ignition{ range = { "monster" }, description = "It gains 600 ATK.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 600, def = 0, dur = "permanent" }) end }
  c:ignition{ range = { "monster" }, description = "Return it to the Extra Deck", operation = function(g) kit.op(g, { op = "toExtra", sel = { t = "target" } }) kit.op(g, { op = "draw", n = 3, who = "me" }) end }
end)
