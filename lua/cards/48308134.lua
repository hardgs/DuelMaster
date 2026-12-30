-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(48308134, "Phantasm Spiral Crash", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "inflict piercing battle damage to your opponent.", condition = function(g) return kit.check_cond(g, { t = "attack" }) end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "piercing", dur = "permanent" }) end }
  c:activate{ range = { "hand" }, description = "You can Special Summon 1 \"Phantasm Spiral Dragon\" from your hand, Deck, or Graveyard, and equip it with this card", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "phantasm spiral dragon" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
