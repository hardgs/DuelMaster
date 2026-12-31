-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(545781, "Mahaama the Fairy Dragon", function(c)
  c:ignition{
    range = { "hand" },
    description = "During your opponent's turn, when either player takes battle damage: You can Special Summon this card from your hand, then apply 1 of these effects.",
    condition = function(g) return (not g.isMyTurn) and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Gain LP equal to that battle damage.", "Inflict damage to your opponent equal to that battle damage." }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
      end
    end,
  }
end)
