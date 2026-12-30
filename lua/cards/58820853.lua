-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(58820853, "Blackwing - Shura the Blue Flame", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Blackwing\" monster with 1500 or less ATK from your Deck, but its effects are negated.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "blackwing" }, atkMax = 1500 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
