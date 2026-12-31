-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37406863, "Fengsheng Mirror", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Look at your opponent's hand. Select and discard 1 Spirit monster to the Graveyard if Spirit monsters exist in his/her hand.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
