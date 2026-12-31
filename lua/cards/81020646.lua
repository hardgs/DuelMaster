-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81020646, "Void Ogre Dragon", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when your opponent activates a Spell/Trap Card while you have no cards in your hand: You can negate the activation and destroy it.",
    condition = function(g) return #g:hand(g.player) == 0 end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
    end,
  }
end)
