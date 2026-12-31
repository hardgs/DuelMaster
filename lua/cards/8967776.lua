-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8967776, "Sephylon, the Ultimate Timelord", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can Special Summon 1 Level 8 or higher Fairy monster from your hand or GY, but its effects are negated, also its ATK becomes 4000.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { race = "Fairy", kind = "monster", levelMin = 8 }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "setStat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, key = "atk", value = 4000 })
    end,
  }
end)
