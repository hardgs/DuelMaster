-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(76145142, "Longirsu, the Orcust Orchestrator", function(c)
  c:ignition{ range = { "monster" }, description = "shuffle them into the Deck", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 2, max = 2 }, where = "banished", who = "me", filter = { where = "banished", who = "me", kind = "monster", race = "Machine" } }) end, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "cannot_attack", dur = "permanent" }) end }
end)
