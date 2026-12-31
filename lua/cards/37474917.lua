-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37474917, "Catapult Warrior", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can Tribute 1 \"Junk\" monster; inflict damage to your opponent equal to the original ATK of the Tributed monster.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "junk" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
