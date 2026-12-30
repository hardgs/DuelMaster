-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(91284003, "Argostars - Swift Capane", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "You can Special Summon this card as an Effect Monster (Warrior/LIGHT/Level 4/ATK 1800/DEF 1800) with the following effect (this card is also still a Trap), then if you have a banished \"Argostars\" monster, you gain 500 LP.", condition = function(g) return kit.check_cond(g, { t = "selfOnField" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
