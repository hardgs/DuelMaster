-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86784733, "Cyberse Synchron", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 Level 4 or lower monster you control; increase its Level by its original Level until the end of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", levelMax = 4 } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your monster(s) in the Extra Monster Zone would be destroyed by battle or card effect, you can banish this card from your GY instead.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
