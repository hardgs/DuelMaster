-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84192580, "Mulcharmy Purulia", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    description = "If you control no cards (Quick Effect): You can discard this card; apply these effects this turn.",
    condition = function(g) return (#g:monsters(g.player) == 0 and #g:spellTraps(g.player) == 0) end,
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Each time your opponent Normal or Special Summons a monster(s) from the hand, im", "Once, during this End Phase, if the number of cards in your hand is more than th" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
      if opt == 2 then
        kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "shuffle" })
      end
    end,
  }
end)
