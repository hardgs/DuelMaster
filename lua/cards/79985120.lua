-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(79985120, "Raidraptor - Revolution Falcon - Air Raid", function(c)
  c:ignition{ range = { "monster" }, description = "destroy it, and if it was face-up", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Raidraptor - Revolution Falcon\" from your Extra Deck, and if you do, attach this card to it as material.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "raidraptor - revolution falcon" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
