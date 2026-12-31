-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4252828, "Mermaid Archer", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 face-up Level 3 or lower monster you control; equip that target to this card.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", levelMax = 3, faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "spell", "field" },
    description = "(You can only equip 1 monster at a time to this card with this effect.) While equipped with a monster by this effect, this card gains 800 ATK.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 800, dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If this card would be destroyed, you can destroy the monster equipped to it with this effect, instead.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
