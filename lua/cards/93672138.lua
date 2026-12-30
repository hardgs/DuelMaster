-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(93672138, "Evil\u{2605}Twin's Trouble Sunny", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can Tribute this card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "tributeSelf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "ki-sikil" } }, n = { min = 0, max = 1 } }, pos = "attack" }) end }
end)
