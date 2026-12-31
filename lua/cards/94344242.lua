-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94344242, "Digital Bug Websolder", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 face-up Attack Position monster you control; change it to Defense Position, and if you do, Special Summon 1 Level 3 Insect-Type monster from your hand in Defense Position.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "If it is Xyz Summoned: The DEF of all face-up monsters your opponent controls be" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "changePos", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "defense" })
      end
    end,
  }
end)
