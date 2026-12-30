-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(52628687, "Spellbook of Life", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon that target in face-up Attack Position and equip it with this card.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
