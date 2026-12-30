-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(78135071, "Exosister Kaspitell", function(c)
  c:ignition{ range = { "monster" }, description = "You can detach 1 material from this card;", cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "exosister" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
