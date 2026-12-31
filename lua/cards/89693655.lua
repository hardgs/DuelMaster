-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89693655, "Subspace Battle", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Apply the following effect, 3 times, in sequence.\n\u{25cf} Each player reveals 1 monster from their Deck that does not have ? ATK. Add the monster with the higher ATK to the hand of the player that revealed it, also destroy the monster with the lower ATK and inflict 500 damage to the player that revealed i",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "lock", who = "both", dur = "end_turn" })
    end,
  }
end)
