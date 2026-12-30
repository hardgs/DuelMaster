-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(23657016, "Tenpai Dragon Genroku", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card as a Tuner", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:quick{ range = { "monster" }, speed = 2, description = "You can Tribute this card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "tributeSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Dragon", names = { "tenpai dragon" }, exclude = "tenpai dragon genroku" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
