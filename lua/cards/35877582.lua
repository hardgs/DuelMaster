-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35877582, "Aiwass, the Magistus Spell Spirit", function(c)
  c:continuous{
    range = { "monster" },
    description = "While this card is an Equip Card, the equipped monster gains 1000 ATK/DEF.",
    stat = { atk = 1000, def = 1000 },
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase (Quick Effect): You can target 1 other face-up monster on the field; equip this card you control to it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true, excludeSelf = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
