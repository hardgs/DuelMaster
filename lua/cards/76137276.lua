-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76137276, "Spell Reclamation", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Discard 1 card and chain this card to a Spell Card you activated. Whenever that Spell Card is sent to the Graveyard, return it to its owner's hand.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = { kind = "spell" } })
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
