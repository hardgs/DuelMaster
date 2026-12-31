-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54573517, "T.G. All Clear", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase, you can Normal Summon 1 \"T.G.\" monster, in addition to your Normal Summon/Set. (You can only gain this effect once per turn.) During your Main Phase: You can destroy 1 \"T.G.\" monster in your hand or field, and if you do, add 1 \"T.G.\" monster with a different name from your De",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "t.g." }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
