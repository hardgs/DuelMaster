-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(7540107, "Gouki Guts", function(c)
  c:continuous{ stat = { atk = 200, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "any", names = { "gouki" } } } }) end, description = "You can make all \"Gouki\" monsters you control gain 200 ATK." }
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Gouki\" card from your Deck to your hand, except \"Gouki Guts\".", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "gouki" }, exclude = "gouki guts" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
