-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(36916401, "Battlin' Boxing Spirits", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Send the top card of your Deck to the Graveyard", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "mill", n = 1, who = "me" }) end }
  c:activate{ range = { "hand" }, description = "Special Summon that target in face-up Defense Position.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "battlin' boxer" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "defense" }) end }
end)
