-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(473469, "Driving Snow", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Destroy 1 Spell or Trap Card on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spell" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
