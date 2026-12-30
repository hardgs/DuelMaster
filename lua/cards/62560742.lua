-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(62560742, "T.G. Recipro Dragonfly", function(c)
  c:ignition{ range = { "monster" }, description = "send it to the Graveyard, then, if all the Synchro Monsters that were used for its Synchro Summon are in your Graveyard", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", names = { "t.g." }, isSynchro = true } }) end, operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
end)
