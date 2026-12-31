-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50433147, "The Nordic Lights", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "\"Nordic\" monsters on the field cannot be destroyed by battle.",
    props = { "indestructible_battle" },
    appliesTo = function(g, t) return kit.matches({ kind = "monster" }, t, g) end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If this card on the field is destroyed: Destroy all \"Nordic\" monsters on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "nordic" }, kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
