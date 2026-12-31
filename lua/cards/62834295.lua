-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62834295, "Orcustrated Einsatz", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent Normal or Special Summons a monster(s) (except during the Damage Step): You can take 1 \"Orcust\" or \"World Legacy\" monster from your hand or Deck, and either send it to the GY or banish it.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
