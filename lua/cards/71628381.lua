-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71628381, "Multiple Piece Golem", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "battle_end",
    description = "At the end of the Battle Phase, if this card attacked or was attacked, you can return it to the Extra Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "Then, if all of the Fusion Material Monsters that were used for the Fusion Summon of this card are in your Graveyard, you can Special Summon them.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
