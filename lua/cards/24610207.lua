-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24610207, "Star Drawing", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card is used for an Xyz Summon, you can treat it as a Level 5 monster. An Xyz Monster that was Summoned using this card as an Xyz Material gains this effect.\n\u{25cf} If it is Xyz Summoned: Draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
