-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7264861, "Infernity Beast", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card attacks while you have no cards in your hand, your opponent cannot activate any Spell or Trap Cards until after the Damage Step.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
