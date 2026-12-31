-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(100463006, "Enhanced Counter", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate 1 of these effects; \u{25cf} When a card or effect is activated that would inflict damage to you: Make that effect damage to you 0. Immediately after that effect resolves, 1 face-up monster you control gains ATK equal to the damage you would have taken.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "During damage calculation, if your monster battles an opponent's monster: Your b", "When you take battle or effect damage: Inflict damage to your opponent equal to " }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
      end
    end,
  }
end)
