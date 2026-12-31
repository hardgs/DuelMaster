-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49275969, "Nidhogg, Generaider Boss of Ice", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your opponent would Special Summon a monster(s) (Quick Effect): You can Tribute 1 \"Generaider\" monster or 1 Wyrm monster; negate the Summon, and if you do, destroy that monster(s).",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "generaider" }, race = "Wyrm", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
