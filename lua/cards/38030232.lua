-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38030232, "Tenyi Spirit - Sahasrara", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 Effect Monster your opponent controls; Special Summon 1 \"Tenyi Spirit Token\" (Wyrm/LIGHT/Level 4/ATK ?/DEF 0).",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", isEffect = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Tenyi Spirit", atk = 0, def = 0, level = 4, attribute = "LIGHT" })
    end,
  }
end)
