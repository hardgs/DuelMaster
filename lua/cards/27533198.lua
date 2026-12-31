-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27533198, "Triangle Ecstasy Harpie Lady Sisters", function(c)
  c:ignition{
    range = { "grave" },
    description = "Gains 500 ATK for each \"Harpie Lady\" in your GY, also your opponent cannot target this card with non-WIND monster effects.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn (Quick Effect): You can destroy all Spells/Traps your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
