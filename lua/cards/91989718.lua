-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(91989718, "Attack Reflector Unit", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 \"Cyber Barrier Dragon\" from your hand or Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "cyber barrier dragon" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
