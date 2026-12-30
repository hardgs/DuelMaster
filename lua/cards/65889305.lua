-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(65889305, "Argostars - Lightning Tydeu", function(c)
  c:ignition{ range = { "monster" }, description = "You can discard 1 card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "discard", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:activate{ description = "you can add 1 \"Argostars\" card from your Deck to your hand, except \"Argostars - Lightning Tydeu\".", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "argostars" }, exclude = "argostars - lightning tydeu" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
