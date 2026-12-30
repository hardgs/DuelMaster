-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(38379052, "Argostars - Slayer Eteo", function(c)
  c:activate{ range = { "set" }, speed = 3, description = "You can Special Summon this card as an Effect Monster (Warrior/LIGHT/Level 4/ATK 800/DEF 800) with the following effect (this card is also still a Trap), then if you have a banished \"Argostars\" monster", condition = function(g) return kit.check_cond(g, { t = "and", c = { { t = "selfOnField" }, { t = "chain", who = "opponent" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:activate{ description = "you can return 1 card on the field to the hand.", operation = function(g) kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "field", filter = { where = "field", who = "both", kind = "any" }, n = { min = 1, max = 1 } } }) end }
end)
