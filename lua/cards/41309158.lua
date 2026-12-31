-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41309158, "CXyz Mechquipped Djinn Angeneral", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "xyz_summoned",
    description = "When this card is Xyz Summoned: You can target 1 Defense Position monster on the field; change that target to face-up Attack Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "When this card inflicts battle damage to your opponent: You can detach 1 Xyz Mat" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "damage", n = 1000, who = "opponent" })
      end
    end,
  }
end)
