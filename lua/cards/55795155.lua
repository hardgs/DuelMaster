-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(55795155, "Pendulum Evolution", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "add 1 Pendulum Monster with 2500 ATK and a different name from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", atk = 2500, typeInc = "Pendulum", exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
