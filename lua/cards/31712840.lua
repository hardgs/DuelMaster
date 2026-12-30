-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(31712840, "Zexal Alliance", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 \"Utopia\" monster from your GY", condition = function(g) return kit.check_cond(g, { t = "event", event = "destroyed", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "utopia" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
