-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22377815, "Aquarian Alessa", function(c)
  c:ignition{
    range = { "monster" },
    description = "While this card is face-up on the field, you can Normal Summon it to have it be treated as an Effect Monster with this effect: \u{25cf} When this card destroys an opponent's monster by battle and sends it to the Graveyard, they discard 1 random card.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
end)
