-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(61399402, "Light Dragon @Ignister", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Link Monster from your GY.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", isLink = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
