-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73860462, "Wonder Xyz", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Immediately after this effect resolves, Xyz Summon 1 Xyz Monster using monsters you control as Materials.",
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "xyz", sel = { t = "search", who = "me", where = "extra", filter = { kind = "monster", isXyz = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
