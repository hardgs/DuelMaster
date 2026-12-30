-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(4081665, "Performage Stilts Launcher", function(c)
  c:ignition{ range = { "hand" }, description = "you can Special Summon this card (from your hand), but you cannot Normal Summon/Set for the rest of this turn.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster" }, n = { min = 0, max = 0 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:quick{ range = { "monster" }, description = "You can banish this card from your Graveyard;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "damage", n = 2000, who = "opponent" }) end }
end)
