-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17857780, "Performapal Cheermole", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "All Pendulum Monsters you control gain 300 ATK.",
    stat = { atk = 300 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster" }, t, g) end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 monster whose current ATK is different from its original ATK; apply the appropriate effect.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "If that monster's current ATK is higher than its original ATK, it gains 1000 ATK", "If that monster's current ATK is lower than its original ATK, it loses 1000 ATK." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
      end
      if opt == 2 then
        kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = -1000, dur = "end_turn" })
      end
    end,
  }
end)
