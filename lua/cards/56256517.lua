-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56256517, "Ledger of Legerdemain", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Banish 3 cards from the top of your Deck, face-down.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "millBanish", n = 3, faceDown = true }) end }
end)
