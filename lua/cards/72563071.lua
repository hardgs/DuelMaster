-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72563071, "Psychic Shockwave", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when your opponent activates a Trap Card. Discard 1 Spell/Trap Card to Special Summon 1 Level 6 DARK Machine-Type monster from your Deck.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = { race = "Machine", attribute = "DARK", kind = "spelltrap", level = 6 } })
    end,
  }
end)
