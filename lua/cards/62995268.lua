-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(62995268, "Woes of the White Forest", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 \"White Forest\" monster from your hand or Deck, then immediately after this effect resolves", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "white forest" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
