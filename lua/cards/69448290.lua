-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(69448290, "Mist Valley Thunderbird", function(c)
  c:trigger{ range = { "hand" }, description = "This card cannot attack during the turn it was Special Summoned by this effect.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "returned_to_hand" }) end, mandatory = true, event = "returned_to_hand", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "cannot_attack", dur = "permanent" }) end }
end)
