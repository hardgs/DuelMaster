-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47693640, "Zombie Tiger", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn, you can either: Target 1 \"Decayed Commander\" you control; equip this card to that target, OR: Unequip this card and Special Summon it in Attack Position.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "decayed commander" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "While equipped by this effect, the equipped monster gains 500 ATK/DEF.",
    stat = { atk = 500, def = 500 },
  }
end)
