-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(31322640, "Allure Palace", function(c)
  c:continuous{ stat = { atk = 500, def = 500 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "monster", race = "Spellcaster" } } }) end, description = "Spellcaster monsters you control gain 500 ATK/DEF." }
  c:activate{ range = { "hand" }, description = "You can send 1 card from your hand to the GY;", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Spellcaster", atkMax = 1500 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
