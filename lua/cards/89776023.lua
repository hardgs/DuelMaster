-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(89776023, "Evoltile Pholis", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Evoltile\" monster from your hand or GY in face-down Defense Position.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", faceUp = false, pos = "defense", names = { "evoltile" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
