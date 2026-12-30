-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(40390147, "Starliege Lord Galaxion", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon 1 \"Galaxy-Eyes Photon Dragon\" from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "galaxy-eyes photon dragon" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "Special Summon 1 \"Galaxy-Eyes Photon Dragon\" from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "galaxy-eyes photon dragon" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
