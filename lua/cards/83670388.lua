-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83670388, "Icejade Curse", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "While an \"Icejade\" monster and \"Icejade Cenote Enion Cradle\" are on the field, your opponent cannot activate the effects of monsters that were Summoned that turn. When a monster is destroyed by battle involving your \"Icejade\" monster: You can target 1 of those destroyed monsters; inflict damage to y",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
