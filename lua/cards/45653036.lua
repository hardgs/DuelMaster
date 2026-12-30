-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(45653036, "Rain Storm", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Destroy 2 cards your opponent controls.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "field", filter = { where = "field", who = "opponent", kind = "any" }, n = { min = 2, max = 2 } } }) end }
end)
