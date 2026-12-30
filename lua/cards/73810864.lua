-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(73810864, "Live\u{2606}Twin Lil-la", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Ki-sikil\" monster from your hand or Deck.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "ki-sikil" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
