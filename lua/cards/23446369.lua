-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23446369, "Eye of Illusion", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "If you control an Illusion or Spellcaster monster: Activate 1 of these effects; \u{25cf} Your Illusion and Spellcaster monsters cannot be destroyed by battle this turn.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "During your opponent's turn: Target 1 face-up monster your opponent controls; ta", "When an opponent's monster declares an attack: Target 1 face-up monster your opp" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "control", sel = { t = "target", n = { min = 1, max = 99, all = true } }, who = "me" })
      end
    end,
  }
end)
