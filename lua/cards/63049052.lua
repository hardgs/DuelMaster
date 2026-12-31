-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63049052, "Bujin Regalia - The Jewel", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 Rank 4 Xyz Monster you control; equip this card to that target. It gains 300 ATK for each Xyz Material attached to it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 300, dur = "end_turn" })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn, while this card is equipped to a monster by this effect: You can attach 1 \"Bujin\" monster from your hand to the equipped monster as an Xyz Material.",
    condition = function(g) return g:flag(g.card, "equip") ~= nil end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
