-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2263869, "Ultimate Slayer", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Your opponent cannot activate monster effects in response to this card's activation. Send 1 monster from your Extra Deck to the GY, then target 1 monster your opponent controls with the same card type (Fusion, Synchro, Xyz, Pendulum, or Link); shuffle it into the Deck.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", isFusion = true, isSynchro = true, isXyz = true, isLink = true, isPendulum = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
