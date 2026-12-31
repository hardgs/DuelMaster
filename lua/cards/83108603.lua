-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83108603, "Hazy Pillar", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 face-up Xyz Monster you control; attach 1 \"Hazy Flame\" monster from your hand or your side of the field to that Xyz Monster as an Xyz Material.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", isXyz = true, faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
