-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(48800175, "The Melody of Awakening Dragon", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Discard 1 card;", cost = function(g) if kit.pay(g, { op = "discard", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Dragon", atkMin = 3000, exclude = "deck" }, n = { min = 0, max = 2 } }, reveal = true }) end }
end)
