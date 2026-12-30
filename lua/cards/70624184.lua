-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70624184, "Constellar Rasalhague", function(c)
  c:ignition{ range = { "monster" }, description = "You can Tribute this card;", cost = function(g) if kit.pay(g, { op = "tributeSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", faceUp = true, pos = "defense", names = { "constellar" }, exclude = "constellar rasalhague" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
