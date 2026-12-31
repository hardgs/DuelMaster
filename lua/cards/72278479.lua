-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72278479, "Black Return", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When exactly 1 \"Blackwing\" monster (and no other monster) is Special Summoned: Target 1 face-up monster your opponent controls; gain LP equal to the ATK of that target, and if you do, return it to the hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
