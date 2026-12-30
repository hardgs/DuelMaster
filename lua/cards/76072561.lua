-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(76072561, "Sky Striker Ace = Zero", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can Tribute this card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "tributeSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "sky striker ace - raye" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
