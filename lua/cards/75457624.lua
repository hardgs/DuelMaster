-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(75457624, "Ritual Beast's Bond", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 \"Ritual Beast\" monster from your Extra Deck, ignoring its Summoning conditions.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "ritual beast" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
