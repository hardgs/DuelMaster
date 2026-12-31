-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29867611, "Amaze Attraction Majestic Merry-Go-Round", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 \"Amazement\" monster you control or 1 face-up monster your opponent controls; equip this card to it. You can apply the following effect, based on which player controls the equipped monster; \u{25cf} You: The equipped monster gains 500 ATK. If it would be destroyed by battle or card effect, you can ",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { names = { "amazement" }, kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Your opponent: The equipped monster loses 500 ATK for each of your \"Attraction\" " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = -500, dur = "end_turn" })
      end
    end,
  }
end)
