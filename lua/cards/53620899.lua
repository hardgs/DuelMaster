-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(53620899, "Mahjong Munia Maidens", function(c)
  c:ignition{ range = { "monster" }, description = "You can draw 1 card", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
  c:ignition{ range = { "monster" }, description = "You can change this card to face-down Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "changePos", sel = { t = "self" }, pos = "facedown" }) end }
end)
