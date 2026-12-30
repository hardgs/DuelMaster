-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25024929, "Just Flip a Coin", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 monster from your GY.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "and", c = { { t = "event", event = "destroyed", who = "opponent" }, { t = "event", event = { "destroyed" } } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
