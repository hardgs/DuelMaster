-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(9576193, "Monster Slots", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "draw 1 card and reveal it, then if the card you drew is a monster with the same Level as the monster on the field, Special Summon it.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
