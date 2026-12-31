-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42956963, "Nightmare Archfiends", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute 1 monster; Special Summon 3 \"Nightmare Archfiend Tokens\" (Fiend-Type/DARK/Level 6/ATK 2000/DEF 2000) to your opponent's field in Attack Position. Each time 1 is destroyed, its controller takes 800 damage.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 3, name = "Nightmare Archfiend Tokens", atk = 0, def = 0, level = 6, attribute = "DARK" })
    end,
  }
end)
