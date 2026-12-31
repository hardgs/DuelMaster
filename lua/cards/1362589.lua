-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1362589, "Photon Crusher", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card attacks, it is changed to Defense Position at the end of the Damage Step.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
