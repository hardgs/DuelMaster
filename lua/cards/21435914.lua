-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21435914, "Dragocytos Corrupted Nethersoul Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
  c:ignition{
    range = { "monster" },
    description = "When this card destroys an opponent's monster by battle and sends it to the Graveyard: You can activate this effect; this card can make a second attack on an opponent's monster in a row.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "attack_twice", dur = "end_turn" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    description = "During your Standby Phase: You can target 1 face-up monster your opponent controls; its ATK becomes half its current ATK, and if it does, inflict damage to your opponent equal to that lost ATK.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "atk", factor = 0.5, dur = "permanent" })
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
