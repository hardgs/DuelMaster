-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79649195, "Armor Break", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "Negate the activation of an Equip Spell Card and destroy it.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
    end,
  }
end)
