-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4162088, "Cyber Laser Dragon", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn, you can destroy 1 monster with ATK or DEF equal to or higher than the ATK of this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
