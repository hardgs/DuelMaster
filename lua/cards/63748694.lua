-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(63748694, "Gunkan Suship Shari Red", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon this card from your hand", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "gunkan" }, exclude = "gunkan suship shari", isXyz = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
