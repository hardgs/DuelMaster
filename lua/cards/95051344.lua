-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95051344, "Eternal Rest", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Destroy all monsters equipped with Equip Cards.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
