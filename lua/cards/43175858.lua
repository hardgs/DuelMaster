-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(43175858, "Toon Kingdom", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Banish 3 cards from the top of your Deck, face-down.", condition = function(g) return kit.check_cond(g, { t = "chain" }) end, operation = function(g) kit.op(g, { op = "millBanish", n = 3, faceDown = true }) end }
end)
