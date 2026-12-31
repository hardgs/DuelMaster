-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17994645, "Assault Blackwing - Sayo the Rain Hider", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    mandatory = true,
    description = "If this card is Synchro Summoned using a \"Blackwing\" monster as Material, it is treated as a Tuner while face-up on the field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "Twice per turn, this card cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
end)
