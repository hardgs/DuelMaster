-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84171830, "Domain of the True Monarchs", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "While you have no cards in your Extra Deck and you are the only player that controls a Tribute Summoned monster, your opponent cannot Special Summon monsters from the Extra Deck. If a Tribute Summoned monster you control attacks an opponent's monster, it gains 800 ATK during damage calculation only.",
    operation = function(g)
      kit.op(g, { op = "lock", who = "opponent", kind = "summon" })
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 800, dur = "end_turn" })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can reduce the Level of 1 monster with 2800 ATK and 1000 DEF in your hand by 2 until the end of this turn (even after they are Summoned/Set, and even if this card leaves the field).",
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, delta = -2, dur = "end_turn" })
    end,
  }
end)
