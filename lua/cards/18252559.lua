-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18252559, "Secret Blast", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Inflict 300 damage to your opponent for each card they control.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 300, who = "opponent" })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If this card you control is destroyed by an opponent's card and sent to your Graveyard: Inflict 1000 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
    end,
  }
end)
