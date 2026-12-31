-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98024118, "White Potan", function(c)
  c:continuous{
    range = { "monster" },
    description = "If you control a face-up Tuner monster, this card cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "When a face-up Tuner monster you control is destroyed by battle and sent to the Graveyard, inflict 500 damage to your opponent.",
    condition = function(g) return (g.event.card ~= nil and g.event.card.owner == g.player and kit.matches({ kind = "monster", isTuner = true, faceUp = true }, g.event.card, g)) end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
