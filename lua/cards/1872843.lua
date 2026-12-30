-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(1872843, "Morpheus, the Dream Mirror White Knight", function(c)
  c:continuous{ props = { "indestructible_battle", "indestructible_effect" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "this card cannot be destroyed by battle or card effects this turn." }
  c:ignition{ range = { "monster" }, description = "You can Tribute this card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "tributeSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "morpheus, the dream mirror black knight" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
