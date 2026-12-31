-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80193355, "Dramatic Rescue", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Activate only when a card is activated that targets an \"Amazoness\" monster. Return the targeted monster to its owner's hand and Special Summon 1 other monster from your hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster", excludeSelf = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
