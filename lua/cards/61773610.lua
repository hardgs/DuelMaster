-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(61773610, "Guardian of the Voiceless Voice", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "You can Special Summon 1 \"Skull Guardian\" from your hand or Deck.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "event", event = "destroyed" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "skull guardian" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
