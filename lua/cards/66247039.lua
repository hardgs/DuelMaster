-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66247039, "Mind Mirror Force", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If your opponent controls 5 or more face-up cards, this card's activation and effect cannot be negated, also you can activate this card the turn it was Set. At any of the following timings: Negate the effects of as many face-up cards your opponent controls as possible, and if you do, destroy them, a",
    operation = function(g)
      local opt = g:selectOption(g.player, { "When the monster your opponent controls with the highest ATK (even if tied) decl", "When your opponent activates a monster effect that would destroy a card(s) on th", "When your opponent activates a monster effect in the hand or field during your t" }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
