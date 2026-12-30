-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(64767757, "Materiactor Critical", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "and if you do, negate the activation, then apply the following effect based on the card type added.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "toDeck", sel = { t = "cards", who = "me", where = "hand", filter = { kind = "any" }, n = { min = 1, max = 1 } }, pos = "bottom" }) end }
  c:continuous{ stat = { atk = 1000, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "any", names = { "materiactor" } } } }) end, description = "\"Materiactor\" Xyz Monsters you control gain 1000 ATK." }
end)
