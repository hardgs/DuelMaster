-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26708437, "Xyz Reborn", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 Xyz Monster in your Graveyard; Special Summon it, and if you do, attach this card to it as an Xyz Material.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
