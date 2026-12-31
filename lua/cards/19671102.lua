-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19671102, "Stairs of Mail", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    description = "During your Main Phase: You can activate this effect; discard 1 \"Tindangle\" card, and if you do, apply 1 of these effects.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Change 1 face-down Defense Position monster you control to face-up Attack Positi", "Change 1 face-up Attack Position monster you control to face-down Defense Positi" }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "changePos", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, pos = "facedown" })
      end
    end,
  }
end)
