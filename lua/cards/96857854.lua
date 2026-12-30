-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(96857854, "Diamond Duston", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon this card in Defense Position as a Normal Monster (Fiend-Type/DARK/Level 1/ATK 0/DEF 1000) to your opponent's field.", condition = function(g) return kit.check_cond(g, { t = "and", c = { { t = "event", event = "destroyed" }, { t = "selfLocation", where = "grave" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "defense" }) end }
end)
