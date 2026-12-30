-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(20007374, "Converging Wishes", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 \"Stardust Dragon\" from your Extra Deck (this is treated as a Synchro Summon), but banish it during the End Phase.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "stardust dragon" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
