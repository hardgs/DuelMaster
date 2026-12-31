-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81193865, "Super Strident Blaze", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "Equip only to a Machine Fusion Monster. Your opponent cannot activate cards or effects during your Battle Phase. At the end of the Damage Step, if the equipped monster attacked an opponent's monster: You can banish 1 \"Cyber Dragon\" monster from your GY; the equipped monster can attack an opponent's ",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "cyber dragon" }, race = "Dragon", kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { race = "Machine", kind = "monster", isFusion = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
