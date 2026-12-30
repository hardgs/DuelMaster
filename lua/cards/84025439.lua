-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(84025439, "Super Quantal Mech King Great Magnus", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 3 \"Super Quantal Mech Beast\" Xyz Monsters with different names from your GY.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "super quantal mech beast" }, isXyz = true }, n = { min = 3, max = 3 } }, pos = "attack" }) end }
end)
