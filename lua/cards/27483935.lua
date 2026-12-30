-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(27483935, "Ancient Gear Commander", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Ancient Gear Golem\" from your hand or GY, ignoring its Summoning conditions.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "ancient gear golem" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
