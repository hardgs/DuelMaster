-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23557835, "Dimension Fusion", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Pay 2000 Life Points. Both players Special Summon as many of their removed from play monsters as possible.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
