-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(37678339, "Oneiros, the Dream Mirror Tormentor", function(c)
  c:ignition{ range = { "monster" }, description = "You can negate that effect.", condition = function(g) return kit.check_cond(g, { t = "selfOnField" }) end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "negated_effects", dur = "end_turn" }) end }
  c:ignition{ range = { "monster" }, description = "You can Tribute this card;", cost = function(g) if kit.pay(g, { op = "tributeSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", pos = "defense", names = { "oneiros, the dream mirror erlking" } }, n = { min = 1, max = 1 } }, pos = "defense" }) end }
end)
