-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47605577, "Squeeze, the New Moon of Raise Moon", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard this card, then activate 1 of these effects (but you can only use each effect of \"Squeeze, the New Moon of Raise Moon\" once per turn); \u{25cf} This turn, each time a card(s) is added to your opponent's hand, except by drawing it, draw 1 card, also you cannot Special Summon from the Extra D",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Draw 1 card." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
    end,
  }
end)
