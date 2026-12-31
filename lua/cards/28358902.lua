-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28358902, "Crimson Sentry", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Tribute this face-up card to return 1 of your monsters destroyed as a result of battle during this turn to the bottom of your Deck.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = "deck", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
