-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(4253484, "Gladiator Beast Hoplomus", function(c)
  c:ignition{ range = { "monster" }, description = "You can shuffle it into the Deck;", operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Beast", names = { "gladiator beast" }, exclude = "gladiator beast hoplomus" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
