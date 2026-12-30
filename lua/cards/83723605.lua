-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(83723605, "Marincess Circulation", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "return it to the Extra Deck, and if you do, Special Summon 1 \"Marincess\" Link Monster from your Extra Deck with the same Link Rating but a different name, but it cannot attack directly or be destroyed by battle this turn.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", attribute = "WATER", isLink = true } }) end, operation = function(g) kit.op(g, { op = "toExtra", sel = { t = "target" } }) end }
end)
