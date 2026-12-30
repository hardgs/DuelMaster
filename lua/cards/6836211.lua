-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(6836211, "The Great Emperor Penguin", function(c)
  c:ignition{ range = { "monster" }, description = "You can Tribute this card;", cost = function(g) if kit.pay(g, { op = "tributeSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "penguin" }, exclude = "the great emperor penguin" }, n = { min = 0, max = 2 } }, pos = "attack" }) end }
end)
