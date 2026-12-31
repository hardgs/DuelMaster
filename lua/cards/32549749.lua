-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32549749, "Arms Regeneration", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of the following effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Target 1 face-up monster you control; it gains 800 ATK until the end of this tur", "Target 1 Equip Spell in either GY; Set it to your field, or equip it to 1 approp" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 800, dur = "end_turn" })
      end
      if opt == 2 then
        kit.op(g, { op = "setCard", sel = { t = "cards", n = { min = 1, max = 99, all = true }, where = "grave", who = "both", filter = { kind = "spell" } } })
      end
    end,
  }
end)
