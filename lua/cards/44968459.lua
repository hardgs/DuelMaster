-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(44968459, "Silent Burning", function(c)
  c:activate{ range = { "hand" }, description = "You can banish this card from your Graveyard;", cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "silent magician" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
