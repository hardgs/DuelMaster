-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69895264, "Labrynth Set-Up", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 2 of your \"Labrynth\" Spells/Traps that are banished or in your GY, except \"Labrynth Set-Up\"; shuffle them into the Deck, then if you control a Fiend monster, you can Set non-\"Labrynth\" Normal Traps with different names directly from your Deck equal to the number shuffled.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = { "grave", "banished" }, who = "me", filter = { names = { "labrynth", "labrynth set-up" }, kind = "spelltrap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "labrynth" } }, n = { min = 1, max = 1 } } })
    end,
  }
end)
