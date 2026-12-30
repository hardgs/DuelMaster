-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(41570943, "Azure Ocean Dragon Lord - Neo-Daedalus Rage", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon up to 3 monsters that mention \"Atlantis, City of the Sea Dragon\" from your GY to your zone this card points to, also you cannot Special Summon for the rest of this turn.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "atlantis, city of the sea dragon" } }, n = { min = 0, max = 3 } }, pos = "attack" }) end }
end)
