-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29477860, "Spiral Discharge", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "While \"Gaia the Dragon Champion\" is in your Monster Zone, your opponent's monsters can only target \"Gaia the Dragon Champion\" for attacks. When an attack is declared involving your \"Gaia the Dragon Champion\": You can target 1 card on the field; destroy it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { names = { "gaia the dragon champion" }, race = "Dragon" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
