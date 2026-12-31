-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17032740, "Elemental HERO Chaos Neos", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Main Phase 1: You can toss a coin 3 times.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "3 Heads: Destroy all monsters your opponent controls.", "2 Heads: For the rest of this turn, the effects of all face-up monsters your opp", "1 Head: Return all monsters you control to the hand." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      end
      if opt == 3 then
        kit.op(g, { op = "toHand", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
