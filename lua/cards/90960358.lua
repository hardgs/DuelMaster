-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(90960358, "Toon Dark Magician Girl", function(c)
  c:trigger{ range = { "grave" }, description = "destroy this card.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "destroyed" }) end, mandatory = true, event = "destroyed", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
