-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(6556178, "Borrel Regenerator", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon it and equip it with this card, but banish it when this card leaves the field.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
  c:activate{ range = { "hand" }, description = "You can draw 1 card.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
