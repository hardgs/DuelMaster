-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54048462, "Fabled Valkyrus", function(c)
  c:ignition{ range = { "monster" }, description = "You can discard 1 Fiend monster;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "discard", n = 1, filter = { where = "field", who = "both", kind = "monster", race = "Fiend" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
