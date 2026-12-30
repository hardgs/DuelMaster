-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(30656940, "Marincess Azuri", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 WATER Cyberse monster with 1000 or less ATK from your Deck, also you cannot Special Summon for the rest of this turn, except WATER monsters.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Cyberse", attribute = "WATER", exclude = "water monsters", atkMax = 1000 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
