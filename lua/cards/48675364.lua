-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48675364, "Archfiend General", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can discard this card to the Graveyard to add 1 \"Pandemonium\" from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "pandemonium" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If this card is on the field but \"Pandemonium\" is not on the field, destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
