-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62499965, "Z-ONE", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When this Set card is destroyed and sent to the Graveyard, select 1 Continuous Spell or Field Spell Card in your Graveyard, and add it to your hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
