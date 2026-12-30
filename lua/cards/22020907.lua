-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(22020907, "Hero Signal", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 Level 4 or lower \"Elemental HERO\" monster from your hand or Deck.", condition = function(g) return kit.check_cond(g, { t = "event", event = "sent_to_grave" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "elemental hero" }, levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
