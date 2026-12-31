-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52653092, "Number S0: Utopic ZEXAL", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "3 \"Number\" Xyz Monsters with the same Rank\n(This card's original Rank is always treated as 1.) You can also Xyz Summon this card by discarding 1 \"Rank-Up-Magic\" Normal Spell Card, then using a \"Utopia\" monster you control as the Xyz Material. (Transfer its Xyz Materials to this card.) This card's Xy",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
end)
