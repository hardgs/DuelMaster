-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44676200, "Hero Barrier", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Negate 1 attack from an opponent's monster. You must control a face-up \"Elemental HERO\" monster to resolve this effect.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
