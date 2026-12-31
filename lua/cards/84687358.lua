-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84687358, "Mirror Force Dragon", function(c)
  c:ignition{
    range = { "monster" },
    description = "When a monster(s) you control is targeted for an attack or by an opponent's card effect (except during the Damage Step): You can destroy all cards your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
