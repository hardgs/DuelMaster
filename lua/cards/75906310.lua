-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(75906310, "Armed Dragon Catapult Cannon", function(c)
  c:quick{ range = { "monster" }, description = "You can banish 1 card from your Deck or Extra Deck, face-up;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "banishFrom", n = 1, from = "deck", filter = { where = "extra", who = "both", kind = "monster", faceUp = true } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "grave", filter = { where = "grave", who = "opponent", kind = "monster" }, n = { min = 1, max = 99, all = true } } }) end }
end)
