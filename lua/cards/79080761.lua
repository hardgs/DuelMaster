-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(79080761, "Gigastone Omega", function(c)
  c:trigger{ range = { "grave" }, description = "destroy all Spell and Trap Cards your opponent controls.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "sent_to_grave" }, reason = "effect" }) end, mandatory = true, event = "sent_to_grave", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "spelltrap", filter = { where = "spelltrap", who = "opponent", kind = "spelltrap" }, n = { min = 1, max = 99, all = true } } }) end }
end)
