-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(91831066, "Aquarium Lighting", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon it, also you cannot Special Summon monsters for the rest of this turn, except Aqua-Type monsters.", condition = function(g) return kit.check_cond(g, { t = "event", event = { "sent_to_grave" } }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", race = "Aqua" } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
