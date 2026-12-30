-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(9925982, "Black Wing Revenge", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 2 \"Blackwing - Black Crest Tokens\" (Winged Beast-Type/DARK/Level 2/ATK 0/DEF 800).", condition = function(g) return kit.check_cond(g, { t = "event", event = "sent_to_grave" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "both", where = "deck", filter = { where = "field", who = "both", kind = "monster", attribute = "DARK", names = { "blackwing - black crest tokens" }, level = 2, atk = 0, isToken = true }, n = { min = 2, max = 2 } }, pos = "attack" }) end }
end)
