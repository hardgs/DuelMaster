-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52711246, "Shiranui Squiresaga", function(c)
  c:ignition{
    range = { "grave", "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can banish 1 face-up monster you control or in your GY, then apply these effects, in sequence, depending on what the monster was before it was banished, if it was any of these.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Zombie: You can have all monsters you control gain 300 ATK.", "FIRE: You can destroy 1 Spell/Trap on the field.", "Synchro: You can destroy 1 monster on the field." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { race = "Zombie", kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = 300, dur = "end_turn" })
      end
      if opt == 2 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } } })
      end
      if opt == 3 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
