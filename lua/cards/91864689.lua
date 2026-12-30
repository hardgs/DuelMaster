-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(91864689, "S-Force Edge Razor", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"S-Force\" monster from your hand in Attack Position, except \"S-Force Edge Razor\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", pos = "attack", names = { "s-force" }, exclude = "s-force edge razor" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
