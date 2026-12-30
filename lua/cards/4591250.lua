-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(4591250, "Amazoness Empress", function(c)
  c:trigger{ range = { "monster" }, description = "inflict piercing battle damage to your opponent.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "attack_declared" }) end, mandatory = true, event = "attack_declared", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "piercing", dur = "permanent" }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Amazoness Queen\" from your hand, Deck, or GY.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "amazoness queen" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
