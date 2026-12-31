-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6859683, "Success Probability 0%", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Send 2 random Fusion Monsters from your opponent's Extra Deck to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "opponent", where = { "extra", "deck" }, filter = { kind = "monster", isFusion = true }, n = { min = 2, max = 2 } } })
    end,
  }
end)
