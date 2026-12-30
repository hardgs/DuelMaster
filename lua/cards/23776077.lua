-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(23776077, "Hazy Flame Basiltrice", function(c)
  c:ignition{ range = { "monster" }, description = "You can detach 1 Xyz Material from this card to target 1 monster your opponent controls or is in their Graveyard;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 200, def = 0, dur = "permanent" }) end }
  c:continuous{ props = { "indestructible_effect" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card cannot be destroyed by card effects." }
end)
