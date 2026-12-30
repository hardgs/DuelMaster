-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17502671, "Infernity General", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon them from the Graveyard, but their effects are negated.", condition = function(g) return kit.check_cond(g, { t = "hand", who = "me", op = "=", n = 0 }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
