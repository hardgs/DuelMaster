-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(64178868, "Battle Survivor", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 card from your GY to your hand, except \"Battle Survivor\", that was sent there during this Battle Phase while you controlled this face-up card.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", faceUp = true, names = { "battle survivor" }, exclude = "battle survivor" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
