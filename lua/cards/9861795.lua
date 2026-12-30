-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(9861795, "Mogmole", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon it from your Graveyard in face-up Defense Position.", limit = { count = 1, per = "duel", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
