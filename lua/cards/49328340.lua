-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49328340, "Spiral Spear Strike", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If \"Gaia The Fierce Knight\", \"Swift Gaia the Fierce Knight\", or \"Gaia the Dragon Champion\" you control attacks a Defense Position monster, inflict piercing battle damage to your opponent. If \"Gaia the Dragon Champion\" inflicts battle damage with this effect: Draw 2 cards, then discard 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
end)
