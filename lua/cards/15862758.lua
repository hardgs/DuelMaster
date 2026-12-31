-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15862758, "Number iC1000: Numerounius Numerounia", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    description = "If this card is Special Summoned by the effect of \"Number C1000: Numerounius\", it gains 100,000 ATK/DEF during your opponent's turn only, also apply the following effects from the start of the next turn after this card was Special Summoned.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Monsters your opponent controls must attack this card, if able.", "At the end of your opponent's turn, if this card did not battle, you win the Due" }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "negateAttack" })
      end
    end,
  }
end)
