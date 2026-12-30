-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(99792080, "Phantasos, the Dream Mirror Foe", function(c)
  c:continuous{ props = { "direct_attack" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card can attack directly this turn." }
  c:ignition{ range = { "monster" }, description = "You can Tribute this card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "tributeSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "phantasos, the dream mirror friend" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
