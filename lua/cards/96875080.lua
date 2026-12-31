-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96875080, "Orbital Bombardment", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Send 1 \"Alien\" monster from your side of the field to the Graveyard to activate this card. Destroy 1 Spell or Trap Card on the field.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "alien" }, kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spell" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
