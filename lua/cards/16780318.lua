-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16780318, "Super All In!", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "draw 1 card and show it, then, if it is a \"Flower Cardian\" monster, you can Special Summon it, ignoring its Summoning conditions.", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) kit.op(g, { op = "halveLp", who = "me" }) end }
  c:activate{ range = { "hand" }, description = "You can add 1 Spell/Trap from your GY to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", exclude = "gy" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
