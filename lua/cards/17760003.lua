-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17760003, "Genex Ally Triarm", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card's effects depend on the Attribute(s) of its non-Tuner Synchro Material Monsters. Once per turn, you can discard 1 card to activate one of its effects: \u{25cf} WIND: Send 1 random card from your opponent's hand to the Graveyard. \u{25cf} WATER: Select 1 Spell/Trap Card on the field, and destroy it. \u{25cf} DA",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = { attribute = "WIND" } })
      kit.op(g, { op = "destroy", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "destroy", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
