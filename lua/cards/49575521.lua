-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(49575521, "Dragonmaid Nudyarl", function(c)
  c:continuous{ props = { "indestructible_effect" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "Cannot be destroyed by card effects while you control a Fusion Monster." }
  c:ignition{ range = { "monster" }, description = "You can discard this card", cost = function(g) if kit.pay(g, { op = "discardSelf" }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = { where = "grave", who = "both", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) end }
  c:ignition{ range = { "monster" }, description = "You can return this card to the hand, and if you do, Special Summon 1 Level 2 \"Dragonmaid\" monster from your hand.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)
