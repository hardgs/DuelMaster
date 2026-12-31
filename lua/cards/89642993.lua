-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89642993, "Number 63: Shamoji Soldier", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can detach 1 Xyz Material from this card, then activate 1 of these effects; \u{25cf} At the start of your opponent's next Standby Phase, each player draws 1 card.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Each player gains 1000 Life Points." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "heal", n = 1000, who = "me" })
      end
    end,
  }
end)
