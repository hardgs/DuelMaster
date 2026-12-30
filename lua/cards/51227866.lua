-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(51227866, "Sky Striker Mecha - Shark Cannon", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "banish that monster, or, if you have 3 or more Spells in your GY", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "me", kind = "monster" }, n = { min = 0, max = 0 } }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = { where = "grave", who = "opponent", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" } }) end }
  c:activate{ range = { "hand" }, description = "you can Special Summon that monster to your field instead, but it cannot attack.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
