-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52123534, "Kumenyo, the Nine-Hued Deer", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase (Quick Effect): You can detach 1 material from this card; attach 1 card from your hand, GY, or banishment to this card, except the detached material.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Gains the following effects, based on the number of different Monster Types attached to it.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "2+: Cannot be destroyed by card effects.", "3+: Draw 2 cards instead of 1 for your normal draw during your Draw Phase." }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "draw", n = 2, who = "me" })
      end
    end,
  }
end)
