-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75292259, "Great Poseidon Beetle", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "destroyed",
    description = "If this card targets an opponent's face-up Attack Position monster for an attack, and that monster is not destroyed by the battle, this card can attack the same monster again in a row. This effect can only be used twice per turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
