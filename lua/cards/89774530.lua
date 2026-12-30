-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(89774530, "Heroic Challenger - Double Lance", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Heroic Challenger - Double Lance\" from your hand or Graveyard in face-up Defense Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", faceUp = true, pos = "defense", names = { "heroic challenger - double lance" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
