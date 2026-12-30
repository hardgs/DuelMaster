-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29439831, "Morgana the Witch of Eyes", function(c)
  c:trigger{ range = { "monster" }, description = "negate that attack.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "attack_declared", who = "opponent" }) end, event = "attack_declared", operation = function(g) kit.op(g, { op = "negateAttack" }) end }
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Morganite\" Spell from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "morganite" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
