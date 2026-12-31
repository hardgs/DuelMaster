-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94014327, "Unchained Firelord of Yama", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your End Phase: You can target up to 2 Fiend monsters in your GY that were destroyed this turn; Special Summon them, but for each one, as long as it remains face-up in your Monster Zone, you cannot Special Summon, except Fiend monsters.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 2 }, where = "grave", who = "me", filter = { race = "Fiend", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card on the field would be destroyed by battle or card effect, you can destroy 1 other face-up card on either field instead.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { faceUp = true, excludeSelf = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
