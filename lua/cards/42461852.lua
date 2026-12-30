-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(42461852, "Cynet Storm", function(c)
  c:continuous{ stat = { atk = 500, def = 500 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", kind = "any" } } }) end, description = "All linked monsters on the field gain 500 ATK/DEF." }
  c:activate{ range = { "hand" }, description = "return it to the Extra Deck.", operation = function(g) kit.op(g, { op = "toExtra", sel = { t = "target" } }) end }
end)
