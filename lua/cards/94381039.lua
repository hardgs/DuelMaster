-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94381039, "Celestia, Lightsworn Angel", function(c)
  c:ignition{ range = { "monster" }, description = "You can send the top 4 cards of your Deck to the GY", operation = function(g) kit.op(g, { op = "mill", n = 4, who = "me" }) end }
  c:ignition{ range = { "monster" }, description = "destroy those targets.", target = function(g) return kit.target(g, { t = "target", n = { min = 0, max = 2 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
