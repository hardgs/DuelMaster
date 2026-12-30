-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(71207871, "Secret Six Samurai - Fuma", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Six Samurai\" monster from your Deck, except \"Secret Six Samurai - Fuma\".", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "six samurai" }, exclude = "secret six samurai - fuma" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
