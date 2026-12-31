-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20727787, "Disarmament", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Destroy all Equip Cards on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
