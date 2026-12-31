-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76218643, "Black Potan", function(c)
  c:continuous{
    range = { "monster" },
    description = "If you control a face-up Tuner monster, this card cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
  c:ignition{
    range = { "monster" },
    description = "When a face-up Tuner monster(s) you control is removed from the field, gain 800 Life Points.",
    operation = function(g)
      kit.op(g, { op = "heal", n = 800, who = "me" })
    end,
  }
end)
