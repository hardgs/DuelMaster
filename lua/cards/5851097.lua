-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5851097, "Vanity's Emptiness", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Neither player can Special Summon monsters. If a card is sent from the Deck or the field to your Graveyard: Destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
