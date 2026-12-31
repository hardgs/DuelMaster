-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7582066, "Psychic Nightmare", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase, you can pick 1 random card in your opponent's hand and call what type of card it is (Monster, Spell or Trap).",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "If you call it right, this card gains 1000 ATK until your opponent's End Phase.",
    stat = { atk = 1000 },
  }
end)
