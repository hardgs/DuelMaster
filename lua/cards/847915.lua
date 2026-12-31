-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(847915, "Number Wall", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Number Wall",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Activate only if you control a \"Number\" monster. \"Number\" monsters on the field cannot be destroyed by card effects, and cannot be destroyed by battle except with another \"Number\" monster. When a \"Number\" monster you control is destroyed, destroy this card.",
    props = { "indestructible_effect" },
    appliesTo = function(g, t) return kit.matches({ kind = "monster" }, t, g) end,
  }
end)
