-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46552140, "Adamancipator Laputite", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "All Rock monsters you control gain 500 ATK/DEF.",
    stat = { atk = 500, def = 500 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Rock", kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase: You can take up to 5 \"Adamancipator\" cards from your Deck and place them on top of your Deck in any order.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "top" })
    end,
  }
end)
