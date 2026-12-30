-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(40318957, "Performapal Skullcrobat Joker", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Performapal\" monster, \"Magician\" Pendulum Monster, or \"Odd-Eyes\" monster from your Deck to your hand, except \"Performapal Skullcrobat Joker\".", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "performapal" }, exclude = "deck", typeInc = "Pendulum" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
