-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41160595, "Spell Calling", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When this face-down card is destroyed and sent to the Graveyard by the effect of a Spell or Trap Card controlled by your opponent, select 1 Quick-Play Spell Card from your Deck and Set it after showing it to your opponent.",
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
