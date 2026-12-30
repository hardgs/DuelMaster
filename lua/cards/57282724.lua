-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(57282724, "World Gears of Theurlogical Demiurgy", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"World Legacy\" monster from your Deck.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "world legacy" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
