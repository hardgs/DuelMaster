-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12760674, "Mordschlag", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Equip only to a Normal Summoned/Set monster you control. It is unaffected by your opponent's activated effects of Special Summoned monsters. During damage calculation, if the equipped monster battles an opponent's Special Summoned monster: That opponent's monster loses ATK/DEF equal to the equipped ",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
