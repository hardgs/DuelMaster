-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(55982698, "Ally of Justice Reverse Break", function(c)
  c:trigger{ range = { "monster" }, description = "destroy that monster immediately with this card's effect without flipping it face-up or applying damage calculation.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "attack_declared" }) end, mandatory = true, event = "attack_declared", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
