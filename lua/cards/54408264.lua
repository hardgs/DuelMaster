-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54408264, "Magikey Battle", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "shuffle it into the Deck, then if you activated this card in response to your opponent's card or effect activation, Normal Monsters and \"Magikey\" monsters you control (except Tokens) are unaffected by that opponent's card effect.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "magikey" }, isNormal = true } }) end, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) end }
end)
