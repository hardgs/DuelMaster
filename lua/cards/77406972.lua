-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(77406972, "Giltia the D. Knight - Soul Spear", function(c)
  c:ignition{ range = { "monster" }, description = "You can banish 1 monster your opponent controls with equal or higher ATK than this card.", operation = function(g) kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "monster", filter = { where = "field", who = "opponent", kind = "monster" }, n = { min = 1, max = 1 } } }) end }
  c:ignition{ range = { "monster" }, description = "You can discard 1 card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "discard", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
