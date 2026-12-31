-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70583986, "Dewloren, Tiger King of the Ice Barrier", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn, you can return any number of face-up cards you control to the owner's hand. For each card returned to the owner's hand by this effect, this card gains 500 ATK until the End Phase.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
    end,
  }
end)
