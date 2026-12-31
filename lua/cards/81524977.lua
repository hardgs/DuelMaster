-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81524977, "Seed Cannon", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each time a Plant-Type monster(s) is Summoned, place 1 Plant Counter on this card (max. 5).",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Plant", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "You can send this card to the Graveyard to inflict 500 damage to your opponent for each Plant Counter on it.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
