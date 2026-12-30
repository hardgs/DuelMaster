-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(49633574, "Fabled Oltro", function(c)
  c:ignition{ range = { "monster" }, description = "You can send 1 card from your hand to the GY;", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "fabled" }, level = 3 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
