-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(67359907, "Disaster, Dragon Ruler of All Apocalypses", function(c)
  c:ignition{ range = { "monster" }, description = "you can banish all monsters from your opponent's field and GY with a same Attribute as this card's materials.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "grave", filter = { where = "grave", who = "opponent", kind = "monster" }, n = { min = 1, max = 99, all = true } } }) end }
end)
