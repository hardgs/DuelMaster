-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60349525, "Cracking Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle with a monster with equal or lower Level.",
    props = { "indestructible_battle" },
  }
  c:ignition{
    range = { "monster" },
    description = "When your opponent Normal or Special Summons exactly 1 monster (and no other monsters are Summoned) while this monster is on the field: You can make that monster lose ATK equal to its Level x 200 (until the end of this turn), and if you do, inflict damage to your opponent equal to the ATK lost by th",
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
