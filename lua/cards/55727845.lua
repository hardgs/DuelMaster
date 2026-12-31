-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55727845, "Number 96: Dark Mist", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "Once per battle, during either player's turn, when an attack is declared involving this card and an opponent's monster: You can detach 1 Xyz Material from this card; halve the ATK of the opponent's monster, and if you do, this card gains that same amount of ATK.",
    operation = function(g)
      kit.op(g, { op = "scaleStat", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, key = "atk", factor = 0.5, dur = "permanent" })
    end,
  }
end)
