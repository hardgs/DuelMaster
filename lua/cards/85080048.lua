-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85080048, "Judgment of Thunder", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when you Summon a Thunder-Type monster(s). Destroy 1 card your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
