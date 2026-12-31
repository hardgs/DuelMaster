-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95923441, "Triamid Hunter", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(You can only gain this effect once per turn.) Once per turn, during your opponent's turn: You can target 1 \"Triamid\" Field Spell Card in your Field Zone; send it to the Graveyard, and if you do, activate 1 \"Triamid\" Field Spell Card from your Deck with a different name (this is a Quick Effect).",
    condition = function(g) return (not g.isMyTurn) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "me", filter = { names = { "triamid" }, kind = "spell", isFieldSpell = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
