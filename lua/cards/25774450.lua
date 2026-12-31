-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25774450, "Mystic Box", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 monster your opponent controls and 1 monster you control; destroy the first target, then give control of the second target to your opponent.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "control", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, who = "opponent" })
    end,
  }
end)
