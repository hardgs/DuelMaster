-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55262310, "Amaze Attraction Rapid Racing", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 \"Amazement\" monster you control or 1 face-up monster your opponent controls; equip this card to it. You can activate the following effect, based on which player controls the equipped monster; \u{25cf} You: Target 1 card in your opponent's GY; change the equipped monster's battle position, and if y",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { names = { "amazement" }, kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Your opponent: Increase the equipped monster's Level by 1 (until the end of this" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "level", sel = { t = "target", n = { min = 1, max = 99, all = true } }, delta = 1, dur = "end_turn" })
      end
    end,
  }
end)
