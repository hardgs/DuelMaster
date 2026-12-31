-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84740193, "Buster Rancher", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Only a monster with an ATK of 1000 points or less can be equipped with this card. During damage calculation, increase the ATK of the monster equipped with this card by 2500 points if the opponent's monster that battles it is in Attack Position and its ATK is 2500 or more, OR if the opponent's monste",
    operation = function(g)
      kit.op(g, { op = "setStat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, key = "atk", value = 2500 })
      kit.op(g, { op = "setStat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, key = "def", value = 2500 })
    end,
  }
end)
