-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(75702749, "Phantasm Spiral Grip", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "It gains 500 ATK.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 500, def = 0, dur = "permanent" }) end }
  c:activate{ range = { "hand" }, description = "You can Special Summon 1 \"Phantasm Spiral Dragon\" from your hand, Deck, or Graveyard, and equip it with this card", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "phantasm spiral dragon" } }, n = { min = 1, max = 1 } }, pos = "attack" }) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) end }
end)
