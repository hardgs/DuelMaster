-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26920296, "Dreamland", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "This card can activate these effects depending on the monster card types on the field.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Fusion: Once per turn, if a monster(s) is sent from your hand or field to the GY", "Synchro: When a monster(s) is Normal or Special Summoned (except during the Dama", "Xyz: Once per turn, during your End Phase: Destroy the monster(s) on the field w" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
      if opt == 2 then
        kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, delta = 1, dur = "end_turn" })
      end
      if opt == 3 then
        kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
