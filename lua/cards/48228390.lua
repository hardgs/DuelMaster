-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48228390, "Pyrite Knight", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is in your hand or GY: You can target 1 Warrior monster (EARTH or FIRE) you control, except \"Pyrite Knight\"; return it to the hand, and if you do, Special Summon this card, then Special Summon 1 \"Pyrite Token\" (Warrior/FIRE/Level 4/ATK 0/DEF 2000) to your opponent's field in Defense Pos",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "pyrite knight" }, race = "Warrior", attribute = "EARTH", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "token", count = 1, name = "this card, then Special Summon 1 \"Pyrite", atk = 0, def = 0, level = 4, attribute = "FIRE", pos = "defense" })
    end,
  }
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Battle Phase (Quick Effect): You can Special Summon 1 Warrior monster from your hand.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Warrior", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
