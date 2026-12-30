-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(65193366, "Spiritual Beast Tamer Winda", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Ritual Beast\" monster from your Deck or Extra Deck, ignoring its Summoning conditions.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "ritual beast" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
