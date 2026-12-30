-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(20618850, "Runick Golden Droplet", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Your opponent draws 1 card, then you banish the top 4 cards of their Deck.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "opponent" }) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "runick" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
