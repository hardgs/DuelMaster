-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17655904, "Burst Stream of Destruction", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control \"Blue-Eyes White Dragon\": Destroy all monsters your opponent controls. \"Blue-Eyes White Dragon\" you control cannot attack the turn you activate this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
