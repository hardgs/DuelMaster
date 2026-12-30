-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(82323997, "Red Nova Dragon/Assault Mode", function(c)
  c:trigger{ range = { "monster" }, description = "negate the attack, then end the Battle Phase.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "attack_declared", who = "opponent" }) end, event = "attack_declared", operation = function(g) kit.op(g, { op = "negateAttack" }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Red Nova Dragon\" from your GY.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "red nova dragon" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
