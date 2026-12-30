-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(38491852, "Vaalmonica Invitare", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 \"Vaalmonica\" monster from your Deck, also for the rest of this turn after this card resolves, you cannot activate the effects of monsters on the field, except \"Vaalmonica\" monsters.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "vaalmonica" }, exclude = "vaalmonica" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
