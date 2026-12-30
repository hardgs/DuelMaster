-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(14124483, "Elemental HERO Honest Neos", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can discard this card", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "discardSelf" }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster", names = { "hero" } } }) end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 2500, def = 0, dur = "end_turn" }) end }
end)
