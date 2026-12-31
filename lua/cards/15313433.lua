-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15313433, "Infernity Reflector", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Activate only by discarding all the cards in your hand when an \"Infernity\" monster you control is destroyed by battle and sent to the Graveyard. Select and Special Summon that monster from your Graveyard, and inflict 1000 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
