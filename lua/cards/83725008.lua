-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83725008, "Jenis, Lightsworn Mender", function(c)
  c:ignition{
    range = { "monster" },
    description = "During the End Phase, if a card(s) was sent from your Deck to the Graveyard by the effect of a \"Lightsworn\" card this turn: Inflict 500 damage to your opponent, and if you do, gain 500 LP.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
