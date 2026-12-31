-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83682725, "Tail Swipe", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 Level 5 or higher Dinosaur monster you control; if that Dinosaur monster is still face-up on the field, choose up to 2 monsters your opponent controls that have a lower Level than it, or are face-down, and return the chosen monsters to the hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { race = "Dinosaur", kind = "monster", levelMin = 5 } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
