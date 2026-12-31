-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79491903, "Reptilianne Naga", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During your End Phase, change this face-up Defense Position card on the field to face-up Attack Position.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
