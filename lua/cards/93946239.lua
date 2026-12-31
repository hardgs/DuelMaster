-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93946239, "Into the Void", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you have 3 or more cards in your hand: Draw 1 card, and if you do, during the End Phase of this turn, discard your entire hand.",
    condition = function(g) return #g:hand(g.player) >= 3 end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
