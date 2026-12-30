-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(93211836, "Genex Army", function(c)
  c:ignition{ range = { "monster" }, description = "you can destroy 1 card your opponent controls.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "field", filter = { where = "field", who = "opponent", kind = "any" }, n = { min = 1, max = 1 } } }) end }
end)
