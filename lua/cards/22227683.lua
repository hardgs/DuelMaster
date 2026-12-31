-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22227683, "Deskbot 004", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_started",
    description = "If this card battles an opponent's monster, during damage calculation (in either player's turn): You can activate this effect once per battle; your opponent takes no battle damage for the rest of this turn, also send 1 \"Deskbot\" monster from your Deck to the Graveyard, except \"Deskbot 004\", and if y",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "deskbot" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "hand" },
    description = "If this card destroys an opponent's monster by battle: You can Special Summon 2 \"Deskbot\" monsters with different Levels from your hand and/or Graveyard in Defense Position.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "deskbot" }, kind = "monster" }, n = { min = 2, max = 2 } }, pos = "defense" })
    end,
  }
end)
