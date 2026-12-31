-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2344618, "Lunalight Masquerade", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase, if this card was activated this turn: You can send 1 \"Lunalight\" monster from your Deck to the GY. If you Fusion Summon a \"Lunalight\" monster: You can add 1 \"Polymerization\" from your GY or banishment to your hand, then you can discard 1 card, and if you do, once, if you Fusi",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "lunalight" }, kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "discard", n = 1, filter = {} })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
