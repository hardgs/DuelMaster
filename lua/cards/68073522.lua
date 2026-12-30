-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(68073522, "Soul Absorption", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Gain 500 LP for each.", condition = function(g) return kit.check_cond(g, { t = "event", event = "banished" }) end, operation = function(g) kit.op(g, { op = "heal", n = 500, who = "me" }) end }
end)
