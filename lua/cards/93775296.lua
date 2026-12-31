-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93775296, "Reverse Reuse", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target up to 2 Flip monsters in your Graveyard; Special Summon them to your opponent's side of the field, in face-up or face-down Defense Position.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 2 }, where = "grave", who = "me", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
