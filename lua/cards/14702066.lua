-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14702066, "Cannon Soldier MK-2", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute 2 monsters to inflict 1500 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 2 } } })
    end,
  }
end)
