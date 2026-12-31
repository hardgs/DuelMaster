-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39711336, "Fushioh Richie", function(c)
  c:ignition{
    range = { "monster" },
    description = "As long as this monster remains face-up on the field, negate the activation and effects of all Spell and Trap Cards that target this card and destroy them.",
    operation = function(g)
      kit.op(g, { op = "negate" })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "When this card is flipped face-up, you can Special Summon 1 Zombie-Type monster from your Graveyard.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { race = "Zombie", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
