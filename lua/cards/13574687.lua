-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13574687, "Turbo Cannon", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn, you can destroy 1 face-up monster on the field and inflict damage to its controller equal to half of its ATK.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
