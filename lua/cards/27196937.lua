-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27196937, "Stardust Flash", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 \"Stardust\" monster in your Graveyard; Special Summon it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "stardust" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
