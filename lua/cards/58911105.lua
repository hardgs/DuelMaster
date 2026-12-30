-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(58911105, "Upstart Golden Ninja", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon 1 Level 4 or lower \"Ninja\" monster from your Deck in face-up Defense Position or face-down Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", faceUp = false, pos = "defense", names = { "ninja" }, levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
