-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38777931, "Release, Reverse, Burst", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute 1 \"Utopia\" monster; destroy all Set Spell and Trap Cards your opponent controls.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "utopia" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spelltrap", faceUp = false }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
