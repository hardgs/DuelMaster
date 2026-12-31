-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4754691, "Amphibious Bugroth MK-11", function(c)
  c:continuous{
    range = { "monster" },
    description = "While \"Umi\" is not on the field, this card gains 700 ATK, also it cannot attack directly.",
    stat = { atk = 700 },
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "While \"Umi\" is on the field: You can target 1 face-up non-WATER monster on the field; destroy it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { attribute = "WATER", kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
