-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(62200831, "Gunkan Sushipyard Seaside Supper Spot", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 \"Gunkan Suship Shari\" from your hand, then Special Summon 1 \"Gunkan\" Xyz Monster from your Extra Deck, by using that card you control as material.", condition = function(g) return kit.check_cond(g, { t = "event", event = "sent_to_grave", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "gunkan suship shari" }, isXyz = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
