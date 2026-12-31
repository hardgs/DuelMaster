-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37580756, "Michizure", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When a monster is sent from the field to your GY, even during the Damage Step: Target 1 monster on the field; destroy it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
