-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(38625110, "Let's Go Together", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Banish 7 cards from the top of your Deck, face-down;", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "grave", who = "me", kind = "monster", faceUp = true, names = { "let's go together" } }, n = { min = 0, max = 0 } }) end, operation = function(g) kit.op(g, { op = "millBanish", n = 7, faceDown = true }) end }
end)
