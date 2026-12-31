-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13536606, "V-LAN Hydra", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 Link-3 or lower monster co-linked to this card; Tribute it, and if you do, Special Summon \"V-LAN Tokens\" (Cyberse/LIGHT/Level 1/ATK 0/DEF 0) equal to the Tributed monster's Link Rating, also you cannot Special Summon monsters with the same Link Rating as that targeted monster for th",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", isLink = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "V-LAN Tokens", atk = 0, def = 0, level = 1, attribute = "LIGHT" })
    end,
  }
end)
