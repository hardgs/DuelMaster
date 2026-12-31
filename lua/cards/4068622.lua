-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4068622, "Blackwing - Aurora the Northern Lights", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Cannot be Normal Summoned/Set. Must be Special Summoned (from your hand) by banishing 2 face-up monsters you control (1 \"Blackwing\" Tuner and 1 non-Tuner), and cannot be Special Summoned by other ways. Once per turn: You can banish 1 \"Blackwing\" Synchro Monster from your Extra Deck; until the End Ph",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = { "extra", "deck" }, filter = { names = { "blackwing" }, kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
