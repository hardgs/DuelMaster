-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31383545, "XX-Saber Darksoul", function(c)
  c:ignition{
    range = { "monster" },
    description = "During the End Phase, if this card was sent from your side of the field to your Graveyard this turn: You can add 1 \"X-Saber\" monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "x-saber" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
