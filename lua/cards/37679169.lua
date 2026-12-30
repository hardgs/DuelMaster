-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(37679169, "Kozmo Delta Shuttle", function(c)
  c:trigger{ range = { "grave" }, description = "You can banish this card from your Graveyard;", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "battle_destroyed" } }) end, event = "battle_destroyed", cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "kozmo" }, levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
