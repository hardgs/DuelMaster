-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(89185742, "Lightning, Dragon Ruler of Drafts", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon 1 \"Tempest, Dragon Ruler of Storms\" from your Deck, but it cannot attack this turn.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Dragon", names = { "tempest, dragon ruler of storms" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
