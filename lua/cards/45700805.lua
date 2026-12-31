-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45700805, "Plasma Warrior Eitom", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can send 1 \"Magnet Warrior\" or \"Magna Warrior\" monster from your Deck to the GY, except \"Plasma Warrior Eitom\"; for the rest of this turn, this card's original ATK becomes 1500, also it can attack directly.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "magnet warrior", "magna warrior" }, race = "Warrior", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "setStat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, key = "atk", value = 1500 })
    end,
  }
end)
