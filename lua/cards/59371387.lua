-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59371387, "The Resolute Meklord Army", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "The Resolute Meklord Army",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "All Attack Position \"Meklord Army\" monsters you control cannot be destroyed by battle, also their effects are negated.",
    props = { "indestructible_battle" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "meklord army" }, kind = "monster" }, t, g) end,
  }
end)
