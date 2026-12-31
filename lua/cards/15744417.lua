-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15744417, "Orgoth the Relentless", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase: You can roll a six-sided die 3 times and this card gains ATK/DEF equal to the total x 100 (until the end of your opponent's turn), then, if 2 of the results were the same, apply the appropriate effect.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If all 3 were the same, apply all of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "1 or 2: This card cannot be destroyed by battle or card effects, until the end o", "3 or 4: Draw 2 cards.", "5 or 6: This card can attack directly this turn." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
        kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
      end
      if opt == 2 then
        kit.op(g, { op = "draw", n = 2, who = "me" })
      end
    end,
  }
end)
