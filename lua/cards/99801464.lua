-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99801464, "Sari of the Silverwing Axe", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 face-up monster on the field; equip this card from your hand or field to it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "It gains 100 ATK/DEF.",
    stat = { atk = 100, def = 100 },
  }
end)
