-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36591747, "Amaze Attraction Thrill Train", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 \"Amazement\" monster you control or 1 face-up monster your opponent controls; equip this card to it. You can activate the following effect, based on which player controls the equipped monster; \u{25cf} You: Change the equipped monster's battle position, then, your opponent chooses 1 \"Attraction\" Tr",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { names = { "amazement" }, kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Your opponent: Banish the equipped monster until the End Phase." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
