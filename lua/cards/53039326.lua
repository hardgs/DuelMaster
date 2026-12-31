-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53039326, "Iron Core Specimen Lab", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    description = "During each of your End Phases, destroy this card unless you reveal 1 \"Iron Core of Koa'ki Meiru\" in your hand. Each time a \"Koa'ki Meiru\" monster on the field is destroyed during the End Phase, its owner can add 1 \"Koa'ki Meiru\" monster from their Deck to their hand.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
