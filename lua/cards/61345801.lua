-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(61345801, "Void Unleashing", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "add 2 \"Shaddoll\" cards from your Deck to your hand of different types (Monster, Spell, or Trap) from the revealed card and each other", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "shaddoll" } }, n = { min = 2, max = 2 } }, reveal = true }) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)
