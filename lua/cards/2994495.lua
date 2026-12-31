-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2994495, "Fuhma Wave", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 face-up monster on the field; destroy 1 monster on the field with the same Attribute, but a different name, as that monster.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
