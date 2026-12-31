-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32975247, "Divine Dragon Titanomakhia", function(c)
  c:ignition{
    range = { "grave" },
    description = "You can banish 3 \"Divine Dragon Titanomakhia\" from your GY and/or face-up field, including this card on the field; destroy all cards your opponent controls.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 3, filter = { names = { "divine dragon titanomakhia" }, race = "Dragon" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
