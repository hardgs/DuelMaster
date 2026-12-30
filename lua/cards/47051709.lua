-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(47051709, "Photon Delta Wing", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Photon Delta Wing\" from your hand or Deck in Defense Position, also you cannot Special Summon for the rest of this turn, except LIGHT monsters.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", pos = "defense", attribute = "LIGHT", names = { "photon delta wing" }, exclude = "light monsters" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
