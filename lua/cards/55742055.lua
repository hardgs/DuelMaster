-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55742055, "Noble Knights of the Round Table", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your End Phase: You can activate each of these effects up to once per turn, depending on the total number of \"Noble Knight\" cards with different names in your Graveyard and/or you control; \u{25cf} 3 or more: Send 1 \"Noble Knight\" card from your Deck to the Graveyard.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "6 or more: Special Summon 1 \"Noble Knight\" monster from your hand, then you can ", "9 or more: Target 1 \"Noble Knight\" monster in your Graveyard; add that target to", "12: Draw 1 card." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "noble knight" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
      if opt == 2 then
        kit.op(g, { op = "toHand", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
      end
      if opt == 3 then
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
    end,
  }
end)
