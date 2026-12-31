-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97922283, "Howl of the Wild", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When a monster you control destroys an opponent's monster by battle and sends it to the Graveyard, inflict 300 damage to your opponent for each face-up Beast-Type monster you control.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 300, who = "opponent" })
    end,
  }
end)
