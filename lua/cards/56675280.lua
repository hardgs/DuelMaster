-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56675280, "Performapal Parrotrio", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Performapal\" monster from your Deck, except a Pendulum Monster.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "performapal" }, exclude = "a pendulum monster", typeInc = "Pendulum" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
