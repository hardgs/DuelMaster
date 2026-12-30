-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(74202664, "One or Eight", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "add it to your hand or Special Summon it.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "lpCompare", op = "<" }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
