-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(11699941, "Karakuri Gama Oil", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon it and equip it with this card.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
