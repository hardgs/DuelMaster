-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(99398682, "Crimson Call", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Add 1 Level 4 or lower Fiend monster from your GY to your hand, or if you control \"Red Dragon Archfiend\" or a Synchro Monster that mentions it", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", race = "Fiend", names = { "red dragon archfiend" }, levelMax = 4, isSynchro = true, exclude = "gy" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
