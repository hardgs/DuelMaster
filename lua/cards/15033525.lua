-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(15033525, "The Blazing Mars", function(c)
  c:ignition{ range = { "hand" }, description = "Special Summon this card, also you cannot Special Summon other monsters for the rest of this turn.", condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "hand" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "inflict 500 damage to your opponent for each monster sent to the Graveyard.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)
