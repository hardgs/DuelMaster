-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81306586, "Nightmare Penguin", function(c)
  c:continuous{
    range = { "monster" },
    description = "All face-up WATER monsters you control gain 200 ATK.",
    stat = { atk = 200 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ attribute = "WATER", kind = "monster", faceUp = true }, t, g) end,
  }
  c:ignition{
    range = { "monster" },
    description = "When this card is flipped face-up: Target 1 card your opponent controls; return that target to the hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
