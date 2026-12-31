-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57270476, "Grave Lure", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Turn the top card of your opponent's Deck face-up, then your opponent shuffles their Deck. When your opponent draws the face-up card, immediately send it to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
