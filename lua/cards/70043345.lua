-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70043345, "U.A. Penalty Box", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "You can banish that opponent's monster until your opponent's 2nd End Phase.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" } }) end }
  c:activate{ description = "You can banish this card from your Graveyard;", cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "u.a." }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
