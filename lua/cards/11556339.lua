-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11556339, "Ritual Beast Steeds", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If you control a \"Ritual Beast\" monster: Destroy monsters on the field up to the number of \"Ritual Beast\" monsters you currently control.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "ritual beast" }, race = "Beast", kind = "monster", isRitual = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
