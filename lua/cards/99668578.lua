-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99668578, "Satellarknight Procyon", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Summoned: You can send 1 \"tellarknight\" monster from your hand to the Graveyard, and if you do, draw 1 card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = { names = { "tellarknight" }, kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
