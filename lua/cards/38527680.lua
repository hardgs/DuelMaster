-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(38527680, "Union Activation", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can banish this card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "banishSelf", from = "any" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", atkMin = 3000, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
