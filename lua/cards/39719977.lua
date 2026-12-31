-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39719977, "Delta Attacker", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "You can only activate this card while there are 3 Normal Monsters of the same name (except Tokens) on your side of the field. The 3 Normal Monsters of the same name can attack your opponent's Life Points directly during the turn this card is activated.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
