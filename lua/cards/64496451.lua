-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(64496451, "Qliphort Disk", function(c)
  c:continuous{ stat = { atk = 300, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "any", names = { "qli" } } } }) end, description = "All \"Qli\" monsters you control gain 300 ATK." }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 2 \"Qli\" monsters from your Deck, but destroy them during the End Phase.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "qli" } }, n = { min = 2, max = 2 } }, pos = "attack" }) end }
end)
