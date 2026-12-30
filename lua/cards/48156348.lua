-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(48156348, "Gladiator Beast Gyzarus", function(c)
  c:ignition{ range = { "monster" }, description = "destroy those targets.", target = function(g) return kit.target(g, { t = "target", n = { min = 0, max = 2 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:ignition{ range = { "monster" }, description = "You can return it to the Extra Deck;", operation = function(g) kit.op(g, { op = "toExtra", sel = { t = "target" } }) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Beast", names = { "gladiator beast" }, exclude = "gladiator beast bestiari" }, n = { min = 2, max = 2 } }, pos = "attack" }) end }
end)
