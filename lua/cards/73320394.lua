-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(73320394, "Evil Lord - Zorc", function(c)
  c:ignition{ range = { "monster" }, description = "You can discard 2 cards, including this card;", cost = function(g) if kit.pay(g, { op = "discard", n = 2 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Fiend", level = 8, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:ignition{ range = { "grave" }, description = "You can Special Summon this card from your GY.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "Destroy 1 card you control.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "field", filter = { where = "field", who = "me", kind = "any" }, n = { min = 1, max = 1 } } }) end }
end)
