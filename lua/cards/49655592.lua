-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49655592, "F.A. Whip Crosser", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Gains ATK equal to its Level x 300. Your opponent must pay 300 LP to activate the effect of a monster whose original Level/Rank is lower than this card's Level. Each time a \"F.A.\" Spell/Trap Card or effect is activated: You can increase this card's Level by 1. If this card is Level 7 or higher, your",
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, delta = 1, dur = "end_turn" })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
