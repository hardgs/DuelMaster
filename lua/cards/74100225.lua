-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74100225, "Evo-Singularity", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 \"Evoltile\" monster and 1 \"Evolsaur\" monster in your Graveyard; Special Summon 1 \"Evolzar\" Xyz Monster from your Extra Deck, and if you do, attach those monsters to it as Xyz Materials.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "evoltile", "evolsaur" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "evolzar" }, kind = "monster", isXyz = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
