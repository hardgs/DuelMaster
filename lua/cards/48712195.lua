-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48712195, "Card Trader", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Standby Phase: You can shuffle 1 card from your hand into the Deck; draw 1 card.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
