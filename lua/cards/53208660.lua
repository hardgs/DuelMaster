-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(53208660, "Pendulum Call", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Discard 1 card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "discard", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "magician" }, typeInc = "Pendulum", exclude = "deck" }, n = { min = 2, max = 2 } }, reveal = true }) end }
end)
