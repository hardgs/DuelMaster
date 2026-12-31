-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68540059, "Metalmorph", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 face-up monster on the field; equip this card to that target. It gains 300 ATK/DEF. If it attacks, it gains ATK equal to half the ATK of the attack target, during damage calculation only.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 300, dur = "end_turn" })
    end,
  }
end)
