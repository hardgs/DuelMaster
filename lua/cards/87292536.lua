-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(87292536, "XX-Saber Ragigura", function(c)
  c:ignition{ range = { "monster" }, description = "you can add 1 \"X-Saber\" monster from your Graveyard to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "x-saber" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
