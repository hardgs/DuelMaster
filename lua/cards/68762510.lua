-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68762510, "Lucky Pied Piper", function(c)
  c:ignition{
    range = { "monster" },
    description = "While this card is face-up on the field, you can Normal Summon it to have it be treated as an Effect Monster with this effect: \u{25cf} When this card destroys an opponent's monster by battle and sends it to the Graveyard, draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
