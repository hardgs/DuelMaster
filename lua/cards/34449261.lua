-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34449261, "Fusion Fright Waltz", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 \"Frightfur\" Fusion Monster you control and 1 Fusion Monster your opponent controls; destroy as many other Special Summoned monsters on the field as possible, then each player that had a monster(s) destroyed by this effect takes damage equal to the combined current ATK of the targeted monste",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { names = { "frightfur" }, kind = "monster", isFusion = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", excludeSelf = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
