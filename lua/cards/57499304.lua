-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57499304, "Reincarnation of the Seventh Emperors", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During damage calculation, if your \"Number\" Xyz Monster that has a number between \"101\" and \"107\" in its name, or your Xyz Monster that has any such monsters as material, battles: Banish that monster you control (also banish its materials).",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During the End Phase of the turn you activated this card, Special Summon 1 Rank 3 or lower Xyz Monster from your Extra Deck, except a \"Number\" monster, and if you do, inflict damage to your opponent equal to its original ATK.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster", isXyz = true }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
