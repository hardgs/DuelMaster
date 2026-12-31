-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14839621, "Boompoline!!", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate this card by choosing 1 unused Monster Zone. If an Effect Monster is Special Summoned to that zone: Return both the monster in that zone and this card to the hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
