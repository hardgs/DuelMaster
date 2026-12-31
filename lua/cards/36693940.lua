-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36693940, "Designer Frightfur", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 \"Edge Imp\" or \"Fluffal\" monster in your Graveyard; Special Summon it, and if you do, it can be treated as a \"Frightfur\" monster for a Fusion Summon.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "edge imp", "fluffal" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
