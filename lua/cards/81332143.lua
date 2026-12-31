-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81332143, "Yu-Jo Friendship", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Offer your opponent a handshake. If they accept your handshake, each player's Life Points become half the combined Life Points of both players. If you have \"Unity\" in your hand and show it to your opponent, they must accept the handshake.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
