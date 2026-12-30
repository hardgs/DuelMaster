-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(82832464, "Awakening of Nephthys", function(c)
  c:continuous{ stat = { atk = 300, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "any", names = { "nephthys" } } } }) end, description = "All \"Nephthys\" monsters you control gain 300 ATK." }
  c:activate{ description = "You can Special Summon 1 \"Nephthys\" monster from your hand, Deck, or GY, but destroy it during the End Phase.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "nephthys" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
