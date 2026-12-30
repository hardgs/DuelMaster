-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(43658697, "U.A. Signing Deal", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 \"U.A.\" monster from your Deck, but its effects are negated, also it cannot be used as Synchro or Xyz Material for a Summon.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "u.a." } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
