-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(71101678, "Earthbound Servant Geo Grasha", function(c)
  c:ignition{ range = { "monster" }, description = "You can destroy all cards your opponent controls.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "field", filter = { where = "field", who = "opponent", kind = "any" }, n = { min = 1, max = 99, all = true } } }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Earthbound\" monster from your Deck or Extra Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "earthbound" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
