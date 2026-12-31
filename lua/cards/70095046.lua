-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70095046, "Clear Vicious Knight", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute Summon this card by Tributing 1 monster that mentions \"Clear World\".",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "clear world" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
