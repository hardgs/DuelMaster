-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(99002135, "Urgent Synthesis", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 Level 4 or lower \"Koa'ki Meiru\" monster from your hand or your Graveyard.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "koa'ki meiru" }, levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
