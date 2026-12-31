-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83828288, "Mamemaki", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 face-up monster your opponent controls; discard cards equal to that monster's Level, and if you do, draw the same number of cards you discarded, then return that monster to the hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
