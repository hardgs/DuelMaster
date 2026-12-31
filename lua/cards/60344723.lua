-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60344723, "Ars Magna Artmage", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can add to your hand, or Special Summon, 1 \"Ars Magna\", \"Artmage\", \"DoomZ\", or \"Elfnote\" monster from your Deck, then if you have 3 or more different Monster Types on your field, you can Special Summon 1 monster from your GY or banishment.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "banished" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
