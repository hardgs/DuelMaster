-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32723153, "Magical Explosion", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Activate only while you have no cards in your hand. Inflict 200 damage to your opponent for each Spell Card in your Graveyard.",
    condition = function(g) return #g:hand(g.player) == 0 end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 200, who = "opponent" })
    end,
  }
end)
