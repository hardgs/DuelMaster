-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29795530, "Mischief of the Yokai", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Each face-up monster on the field loses 2 Levels, until the End Phase. You can remove from play this card from your Graveyard to select 1 face-up monster, and reduce its Level by 1, until the End Phase. This effect cannot be activated the turn this card is sent to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "level", sel = { t = "self", n = { min = 1, max = 99, all = true } }, delta = -1, dur = "end_turn" })
    end,
  }
end)
