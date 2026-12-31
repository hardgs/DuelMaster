-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11699941, "Karakuri Gama Oil", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate this card by targeting 1 \"Karakuri\" monster in your GY; Special Summon it and equip it with this card.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if the battle position of a face-up \"Karakuri\" monster(s) you control is changed: The equipped monster gains 500 ATK/DEF (even if this card is no longer equipped).",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
    end,
  }
end)
