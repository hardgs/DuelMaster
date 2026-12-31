-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26509612, "Terra Firma Gravity", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    description = "During your opponent's Battle Phase, if you control \"Elemental HERO Terra Firma\": This turn, all Level 4 or lower monsters your opponent controls that can attack a face-up \"Elemental HERO Terra Firma\" you control must attack it, and cannot otherwise attack.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
