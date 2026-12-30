-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(24635329, "Qadshaddoll Keios", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Shaddoll\" monster from your hand in face-up or face-down Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", faceUp = false, pos = "defense", names = { "shaddoll" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
