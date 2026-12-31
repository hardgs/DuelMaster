-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61011311, "Zenmailfunction", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 \"Wind-Up\" monster in your Graveyard; Special Summon it in face-up Defense Position. Its effect(s) is negated, and it cannot be Tributed or used as a Synchro Material Monster.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "wind-up" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
