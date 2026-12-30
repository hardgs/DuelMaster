-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(58786132, "Lucius the Shadow Vassal", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon this card from your hand, also you cannot Special Summon monsters from the Extra Deck for the rest of this turn.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:continuous{ range = { "monster", "spell", "field" }, props = { "lock_all" }, description = "Your opponent cannot activate cards or effects in response to this effect's activation." }
end)
