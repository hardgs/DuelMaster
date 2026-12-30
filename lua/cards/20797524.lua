-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(20797524, "Tricular", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 \"Bicular\" from your hand or Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "bicular" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
