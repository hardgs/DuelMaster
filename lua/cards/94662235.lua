-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94662235, "Bending Destiny", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "Activate only if all face-up monsters you control are \"Fortune Lady\" monsters. Negate the activation of a Spell or Trap Card, or the Normal Summon of a monster, and remove that card from play. The card removed from play by this effect is returned to its owner's hand during the End Phase.",
    operation = function(g)
      kit.op(g, { op = "negate" })
    end,
  }
end)
