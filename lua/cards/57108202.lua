-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(57108202, "Morphtronic Remoten", function(c)
  c:ignition{ range = { "monster" }, description = "banish that target and add 1 \"Morphtronic\" monster with the same Level as the target from your Deck to your hand.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "morphtronic" } } }) end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)
