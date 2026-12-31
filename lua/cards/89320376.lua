-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89320376, "World Legacy Pawns", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "You can target 1 face-down monster you control; change it to face-up Attack or Defense Position. You can shuffle 1 \"Krawler\" monster from your GY into the Main Deck, then target 1 face-up monster you control; change it to face-down Defense Position.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", faceUp = false } })
    end,
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "facedown" })
    end,
  }
end)
