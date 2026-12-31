-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57541158, "Marincess Sleepy Maiden", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 \"Marincess\" card you control; Special Summon this card from your hand, and if you do, it gains this effect.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "marincess" } } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "While this card is in the Monster Zone, the targeted card cannot be destroyed by" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
