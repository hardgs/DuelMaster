-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(32828466, "Wake Up Your Elemental HERO", function(c)
  c:ignition{ range = { "monster" }, description = "Destroy that monster", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:trigger{ range = { "grave" }, description = "Special Summon 1 Warrior monster from your hand or Deck.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "destroyed" }) end, mandatory = true, event = "destroyed", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Warrior" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
