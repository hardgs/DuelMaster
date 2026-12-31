-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15415552, "Mortilux Heruvur", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a monster(s) is sent to your opponent's GY (except during the Damage Step): You can target 1 of them; attach it to this card.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "2+: Cannot be destroyed by battle or card effects.", "3+: Your opponent cannot target cards in the GYs with card effects.", "4+: You can detach 3 materials from this card; send 1 monster on the field to th" }, "Choose an effect")
      if opt == 3 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
