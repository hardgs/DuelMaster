-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58990631, "Automatic Laser", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "When your opponent Normal or Special Summons a monster(s) with 1000 or more ATK, reveal 1 \"Iron Core of Koa'ki Meiru\" in your hand to activate this card. Destroy that Summoned monster(s).",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
