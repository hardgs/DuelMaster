-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25419323, "Dinomorphia Shell", function(c)
  c:activate{
    range = { "grave" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "At the start of your opponent's Battle Phase: Pay half your LP; Special Summon 1 \"Dinomorphia Token\" (Dinosaur/DARK/Level 10/ATK 0/DEF 3000), and if you do, for the rest of this turn, while you control that Token in your Monster Zone, your opponent cannot target other monsters for attacks, except th",
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Dinomorphia", atk = 0, def = 0, level = 10, attribute = "DARK" })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
