-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(47346845, "Batteryman AAA", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 \"Batteryman AAA\" from your hand or Graveyard.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "batteryman aaa" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
