-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46701379, "Valkyrie Funfte", function(c)
  c:continuous{
    range = { "monster" },
    description = "\"Valkyrie\" monsters you control gain 200 ATK for each of your opponent's banished monsters.",
    stat = { atk = 200 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "valkyrie" }, kind = "monster" }, t, g) end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a \"Valkyrie\" monster other than \"Valkyrie Funfte\": You can send 1 Spell/Trap from your Deck to the GY.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
