-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17616743, "Evil Eye Awakening", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 \"Evil Eye\" monster from your hand or GY, or, if \"Evil Eye of Selene\" is in your Spell & Trap Zone", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "evil eye" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:activate{ range = { "hand" }, description = "you can Special Summon 1 \"Evil Eye\" monster from your Deck instead.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "evil eye" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
