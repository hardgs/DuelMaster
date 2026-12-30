-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(85673903, "Altergeist Fijialert", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon this card from your hand to your zone that target points to, also, for the rest of this turn, that monster is also treated as an \"Altergeist\" monster.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster", isLink = true } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
