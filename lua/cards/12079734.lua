-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12079734, "Delta Tri", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card destroys an opponent's monster by battle, select and activate 1 of these effects: \n\u{25cf} Select 1 appropriate Union monster in your Graveyard and equip it to this card. \n\u{25cf} Select 1 face-up LIGHT Machine-Type monster you control, and return it to the Deck. Then draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
