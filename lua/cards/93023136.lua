-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(93023136, "Fallen Angel in Darkness", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 \"Darklord\" monster from your hand, Deck, or banishment, ignoring its Summoning conditions.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "darklord" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
