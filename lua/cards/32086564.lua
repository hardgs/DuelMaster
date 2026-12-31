-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32086564, "Xyz Tribalrivals", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Xyz Tribalrivals",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Face-up Xyz Monsters on the field with 2 or more Xyz Materials cannot be destroyed by card effects. After damage calculation, if an Xyz Monster you control battles an opponent's monster: Destroy that opponent's monster. That Xyz Monster must have 2 or more Xyz Materials attached to activate and to r",
    props = { "indestructible_battle", "indestructible_effect" },
    appliesTo = function(g, t) return kit.matches({ kind = "monster", isXyz = true, faceUp = true }, t, g) end,
  }
end)
