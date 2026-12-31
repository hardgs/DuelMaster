-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89238128, "Cyberse Accelerator", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Battle Phase (Quick Effect): You can target 1 Cyberse monster this card points to and activate 1 of these effects; \u{25cf} It gains 2000 ATK until the end of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { race = "Cyberse", kind = "monster" } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "It can make up to 2 attacks on monsters during each Battle Phase this turn. This" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "cannot_attack", dur = "end_turn" })
      end
    end,
  }
end)
