-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59385322, "Core Blaster", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Equip only to a \"Koa'ki Meiru\" monster. If it battles a LIGHT or DARK monster, destroy that monster without applying damage calculation.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "koa'ki meiru" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
