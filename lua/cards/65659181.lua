-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65659181, "Vylon Polytope", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Target any number of \"Vylon\" Monster Cards you control that are Equip Cards; Special Summon them in face-up Defense Position. Banish them when they leave the field.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 99, all = true }, where = "monster", who = "me", filter = { names = { "vylon" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
