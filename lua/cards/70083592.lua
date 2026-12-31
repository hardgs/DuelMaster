-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70083592, "Suture Rebirth", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 \"Fluffal\" or \"Frightfur\" monster in your Graveyard; Special Summon it, but its effects are negated.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "fluffal", "frightfur" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
