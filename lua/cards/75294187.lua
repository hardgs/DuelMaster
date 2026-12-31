-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75294187, "Terrifying Trap Hole Nightmare", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent has Special Summoned a monster(s) this turn: Target 1 monster your opponent controls with 2000 or more ATK; destroy it, then if you have a \"Hole\" Normal Trap in your GY, you can banish 1 monster from your opponent's GY.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", atkMin = 2000 } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "grave", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
