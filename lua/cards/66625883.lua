-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66625883, "Karakuri Strategist mdl 248 \"Nishipachi\"", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this face-up Attack Position card is selected as an attack target, change it to Defense Position.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    mandatory = true,
    description = "When this card is Normal or Special Summoned, select 1 monster on the field, and change its battle position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
