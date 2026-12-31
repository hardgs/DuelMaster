-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89208725, "Metaverse", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Take 1 Field Spell from your Deck, and either activate it or add it to your hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
