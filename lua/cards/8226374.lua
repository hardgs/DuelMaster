-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(8226374, "Gimmick Puppet Humpty Dumpty", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Gimmick Puppet\" monster from your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "gimmick puppet" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
