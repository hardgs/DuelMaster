-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(59708927, "Umbral Horror Ghost", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card and 1 Level 4 or lower Fiend-Type monster from your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
