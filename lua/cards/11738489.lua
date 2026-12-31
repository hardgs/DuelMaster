-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11738489, "The Arrival Cyberse @Ignister", function(c)
  c:continuous{
    range = { "monster" },
    description = "Unaffected by other cards' effects.",
    props = { "indestructible_effect" },
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 other monster on the field; destroy it, and if you do, Special Summon 1 \"@Ignister Token\" (Cyberse/DARK/Level 1/ATK 0/DEF 0) to your zone this card points to.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", excludeSelf = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "token", count = 1, name = "@Ignister", atk = 0, def = 0, level = 1, attribute = "DARK" })
    end,
  }
end)
