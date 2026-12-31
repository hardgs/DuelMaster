-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93431518, "Gateway to Dark World", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "Target 1 \"Dark World\" monster in your Graveyard; Special Summon that target. You cannot Summon other monsters the turn you activate this card (but you can Set).",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "dark world" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
