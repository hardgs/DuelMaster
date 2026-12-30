-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(23571046, "Quillbolt Hedgehog", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card, but banish it when it leaves the field.", condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "grave" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
