-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(98263709, "Galaxy Mirror Sage", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 4 or lower \"Galaxy\" monster from your Deck or Graveyard in face-down Defense Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", faceUp = false, pos = "defense", names = { "galaxy" }, levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)
