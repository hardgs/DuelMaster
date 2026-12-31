-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24649931, "Materialization", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 face-up Monster Card in any Spell & Trap Zone, then activate 1 of these effects; \u{25cf} Special Summon it to its owner's field.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "both", filter = { kind = "spelltrap", faceUp = true } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Return it to the hand.", "Destroy it, then you can destroy 1 monster on the field with an equal or lower L" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
      if opt == 2 then
        kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
