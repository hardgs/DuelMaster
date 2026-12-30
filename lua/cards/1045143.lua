-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(1045143, "Geargiano Mk-II", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Geargia\" monster from your hand or Graveyard in Defense Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", pos = "defense", names = { "geargia" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
