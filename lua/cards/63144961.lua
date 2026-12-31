-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63144961, "Majestic Absorption", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 \"Stardust Dragon\", or 1 Synchro Monster that mentions it, that you control, then activate 1 of these effects; \u{25cf} Equip 1 face-up monster your opponent controls to that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "stardust dragon" }, race = "Dragon", kind = "monster", isSynchro = true } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "It can attack directly this turn.", "This turn, each time it destroys an opponent's monster by battle, inflict damage" }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
      end
    end,
  }
end)
