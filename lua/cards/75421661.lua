-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75421661, "Dododo Swordsman", function(c)
  c:continuous{
    range = { "monster" },
    description = "While this Flip Summoned card is face-up on the field, it gains 3500 ATK.",
    stat = { atk = 3500 },
  }
  c:ignition{
    range = { "monster" },
    description = "When this card is flipped face-up: You can target up to 2 face-up monsters on the field; destroy them.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 2 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
