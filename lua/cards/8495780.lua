-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(8495780, "Deep Sea Artisan", function(c)
  c:ignition{ range = { "monster" }, description = "You can reveal this card;", cost = function(g) if kit.pay(g, { op = "revealSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "revealHand", who = "opponent" }) end }
  c:ignition{ range = { "monster" }, description = "You can send the top card of your Deck to the GY", operation = function(g) kit.op(g, { op = "mill", n = 1, who = "me" }) end }
  c:ignition{ range = { "monster" }, description = "Special Summon it, but negate its effects.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", attribute = "WATER", names = { "deep sea artisan" }, exclude = "deep sea artisan", levelMax = 4 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
