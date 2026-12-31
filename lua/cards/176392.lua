-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(176392, "Koa'ki Meiru Prototype", function(c)
  c:ignition{
    range = { "monster" },
    description = "If a face-up \"Koa'ki Meiru\" monster(s) on the field would be destroyed during the End Phase, you can destroy this card instead.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "When a face-up \"Koa'ki Meiru\" monster(s) on the field is destroyed during the End Phase, you can Special Summon 1 \"Koa'ki Meiru Token\" (Rock-Type/EARTH/Level 4/ATK 1800/DEF 1800).",
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Koa'ki Meiru", atk = 0, def = 0, level = 4, attribute = "EARTH" })
    end,
  }
end)
