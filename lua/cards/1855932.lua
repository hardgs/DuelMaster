-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(1855932, "Bujintei Kagutsuchi", function(c)
  c:trigger{ range = { "monster" }, description = "Send the top 5 cards of your Deck to the Graveyard (or your entire Deck, if less than 5), also this card gains 100 ATK for each \"Bujin\" card sent to the Graveyard by this effect.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, mandatory = true, event = "special_summoned", operation = function(g) kit.op(g, { op = "mill", n = 5, who = "me" }) end }
end)
