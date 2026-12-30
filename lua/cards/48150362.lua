-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(48150362, "Destiny HERO - Drawhand", function(c)
  c:ignition{ range = { "grave" }, description = "You can Special Summon this card from your GY, but banish it when it leaves the field.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
