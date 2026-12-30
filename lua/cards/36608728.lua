-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(36608728, "Saiba the Fighting Swordsmith", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon it (but its effects are negated), also this card cannot be used as Synchro Material for the rest of this turn.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", race = "Warrior", levelMax = 6 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
