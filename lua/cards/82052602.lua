-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(82052602, "Gagagaback", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon from your Graveyard as many monsters as possible that were destroyed by battle this turn, in face-up Defense Position", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", faceUp = true, pos = "defense" }, n = { min = 1, max = 99 } }, pos = "attack" }) kit.op(g, { op = "damage", n = 600, who = "me" }) end }
end)
