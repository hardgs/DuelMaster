-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8323633, "Cloak and Dagger", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Declare 1 Monster Card name. If your opponent Normal Summons, Special Summons, or flips that monster(s) face-up, remove that monster(s) and this card from play.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
