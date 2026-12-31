-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47077318, "Sylvan Mikorange", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card you control is destroyed by your opponent's card (either by battle or by card effect) and sent to your Graveyard: You can excavate the top card of your Deck, and if it is a Plant-Type monster, send it to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "If this card is excavated from the Deck and sent to the Graveyard by a card effect: All Plant-Type monsters you currently control gain 300 ATK and DEF.",
    stat = { atk = 300, def = 300 },
    appliesTo = function(g, t) return kit.matches({ race = "Plant", kind = "monster" }, t, g) end,
  }
end)
