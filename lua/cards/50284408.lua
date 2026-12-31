-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50284408, "Angelechy Castellan", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can target 1 opponent's monster in this card's adjacent column, or 1 card in your opponent's Spell & Trap Zone that is 2 columns away from this card's; banish that card.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "opponent", filter = { kind = "spelltrap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If this card is placed in the Spell & Trap Zone as a Continuous Spell: You can send 1 \"Angelechy\" card from your Deck to the GY.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "angelechy" } }, n = { min = 1, max = 1 } } })
    end,
  }
end)
