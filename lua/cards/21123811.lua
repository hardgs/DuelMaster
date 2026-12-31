-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21123811, "Cosmic Blazar Dragon", function(c)
  c:quick{
    range = { "grave" },
    speed = 2,
    description = "You can banish this card until the End Phase to activate 1 of these effects; \u{25cf} When your opponent activates a card or effect: Negate the activation, and if you do, destroy that card.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "When your opponent would Summon a monster(s): Negate the Summon, and if you do, ", "When an opponent's monster declares an attack: Negate the attack, then end the B" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
      if opt == 2 then
        kit.op(g, { op = "negateAttack" })
      end
    end,
  }
end)
