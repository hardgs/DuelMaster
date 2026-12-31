-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11881272, "Favorite Hero", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Equip only to a Level 5 or higher \"HERO\" monster. If you control a card in your Field Zone, the equipped monster gains ATK equal to its original DEF, also your opponent cannot target it with card effects. At the start of the Battle Phase: You can activate 1 Field Spell directly from your hand or Dec",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "attack_twice", dur = "end_turn" })
    end,
  }
end)
