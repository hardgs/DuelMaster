-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84262395, "Earthbound Release", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When a Level 6 or higher monster(s) is Normal or Special Summoned: Tribute 1 Level 10 \"Earthbound\" monster; destroy as many monsters your opponent controls as possible, and if you do, inflict damage to your opponent equal to the combined original ATK of those destroyed monster(s).",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "earthbound" }, kind = "monster", level = 10 } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
