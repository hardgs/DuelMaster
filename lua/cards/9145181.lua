-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9145181, "Ritual Sealing", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Destroy 1 face-up Ritual Monster on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", isRitual = true, faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
