-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36319131, "Fighting Flame Dragon", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Except during the Damage Step (Quick Effect): You can target 1 Warrior Fusion Monster you control; equip this card from your field or GY to that monster you control as an Equip Spell.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { race = "Warrior", kind = "monster", isFusion = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "While this card is equipped to \"Flame Swordsman\" or a monster that mentions it, the equipped monster gains 700 ATK and can make a second attack during each Battle Phase.",
    stat = { atk = 700 },
  }
end)
