-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72767833, "Card Rotator", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Send 1 card from your hand to the Graveyard. Change the battle positions of all monsters your opponent controls. (Face-down Defense Position monsters are flipped to face-up Attack Position.)",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
