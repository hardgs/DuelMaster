-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62543393, "Lekunga", function(c)
  c:ignition{
    range = { "grave" },
    description = "You can banish 2 WATER monsters from your Graveyard; Special Summon 1 \"Lekunga Token\" (Plant-Type/WATER/Level 2/ATK 700/DEF 700) in Attack Position.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 2, filter = { attribute = "WATER", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Lekunga", atk = 0, def = 0, level = 2, attribute = "WATER" })
    end,
  }
end)
