-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55795155, "Pendulum Evolution", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can shuffle 1 Pendulum Monster from your hand into the Deck; add 1 Pendulum Monster with 2500 ATK and a different name from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", atk = 2500 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase, if you Special Summoned a face-down Pendulum Monster(s) from your Extra Deck this turn, you can: Immediately after this effect resolves, Pendulum Summon a monster(s). You can target 1 \"Supreme King Z-ARC\" you control; it can attack all your opponent's monsters once each this ",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { names = { "supreme king z-arc" } } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
