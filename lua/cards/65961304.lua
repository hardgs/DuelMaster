-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(65961304, "Kewl Tune B2B", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "add it to your hand or Special Summon it, then immediately after this effect resolves", limit = { count = 2, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "monster" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", exclude = "a level 10 tuner", level = 10, typeInc = "Tuner" } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
