-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97795930, "Phantasm Spiral Assault", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Target 1 \"Phantasm Spiral Dragon\" you control; when it destroys 3 Effect Monsters your opponent controls, by battle, while equipped with 3 or more \"Phantasm Spiral\" Equip Spell Cards with different names, you win the Duel. If \"Umi\" is on the field, you can activate this card from your hand. If a Nor",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "phantasm spiral dragon" }, race = "Dragon" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
