-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(74875003, "Ra's Disciple", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon up to 2 \"Ra's Disciple\" from your hand and/or Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "ra's disciple" } }, n = { min = 0, max = 2 } }, pos = "attack" }) end }
end)
