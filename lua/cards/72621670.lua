-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72621670, "Double Magical Arm Bind", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute 2 monsters, then target 2 face-up monsters your opponent controls; take control of both targets until your End Phase.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 2, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "cards", who = "me", where = "field", filter = {}, n = { min = 1, max = 1 } }, who = "me" })
    end,
  }
end)
