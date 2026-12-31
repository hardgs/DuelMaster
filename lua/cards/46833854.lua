-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46833854, "Fabled Topi", function(c)
  c:ignition{
    range = { "hand" },
    description = "If your opponent has 2 or more cards in their hand than you do: You can reveal 1 \"Fabled\" monster in your hand and Tribute this face-up card, then target 2 Spell/Trap Cards your opponent controls; destroy those targets.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "opponent", filter = { kind = "spelltrap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
