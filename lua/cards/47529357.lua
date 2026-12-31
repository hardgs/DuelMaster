-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47529357, "Mist Body", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Mist Body",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "The equipped monster cannot be destroyed by battle.",
    props = { "indestructible_battle" },
    appliesTo = function(g, t) return kit.matches({ kind = "monster" }, t, g) end,
  }
end)
