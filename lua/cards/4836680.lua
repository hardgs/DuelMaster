-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4836680, "Performapal Odd-Eyes Seer", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 \"Performapal\" or \"Odd-Eyes\" card in your GY; add it to your hand, then destroy this card.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "performapal", "odd-eyes" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase, if you control this Pendulum Summoned card: You can activate the following effect, based on its battle position; \u{25cf} Attack Position: You can banish this card, then target 1 \"Performapal\" or \"Odd-Eyes\" monster in your GY; Special Summon it.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Defense Position: Take 1 \"Performapal\" or \"Odd-Eyes\" Pendulum Monster from your " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
