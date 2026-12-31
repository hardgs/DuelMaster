-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32965616, "Elemental Grace Doriado", function(c)
  c:quick{
    range = { "grave" },
    speed = 2,
    description = "When your opponent would Special Summon a monster(s) (Quick Effect): You can banish 3 monsters from your GY; negate the Summon, and if you do, destroy that monster(s).",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 3, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
