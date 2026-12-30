-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(63806265, "Rainbow Gravity", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 \"Ultimate Crystal\" monster from your Deck or Graveyard, ignoring the Summoning conditions.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "ultimate crystal" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
