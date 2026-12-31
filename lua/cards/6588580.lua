-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6588580, "Thermal Genex", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 200 ATK for each FIRE monster in your Graveyard.",
    stat = { atk = function(g, t) return 200 * #kit.candidates({ t = "cards", who = "me", where = "grave", filter = { attribute = "FIRE", kind = "monster" } }, g) end },
  }
  c:ignition{
    range = { "grave" },
    description = "If this card destroys an opponent's monster by battle, inflict 200 damage to your opponent for each \"Genex\" monster in your Graveyard.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 200, who = "opponent" })
    end,
  }
end)
