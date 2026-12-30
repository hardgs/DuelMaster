-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(93684009, "Gladiator Rejection", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can Special Summon 1 \"Gladiator Beast\" monster from your Deck with a different Type from the monsters you control, in Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", pos = "defense", names = { "gladiator beast" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
