-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72709014, "Trial of the Princesses", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Equip only to \"White Magician Pikeru\" or \"Ebon Magician Curran\"; it gains 800 ATK. During a turn that the equipped monster destroyed a Level 5 or higher monster by battle, you can Tribute the equipped monster and this card to Special Summon from your hand or Deck: 1 \"Princess Pikeru\" if you Tributed",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { names = { "white magician pikeru", "ebon magician curran" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 800, dur = "end_turn" })
      kit.op(g, { op = "tribute", sel = { t = "target", n = { min = 1, max = 1 } } })
    end,
  }
end)
