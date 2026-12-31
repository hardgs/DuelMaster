-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66984907, "Amaze Attraction Cyclo-Coaster", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 \"Amazement\" monster you control or 1 face-up monster your opponent controls; equip this card to it. You can activate the following effect, based on which player controls the equipped monster; \u{25cf} You: Target 1 Spell/Trap your opponent controls; send both it and this card to the GY.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { names = { "amazement" }, kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Your opponent: Add 1 \"Amazement\" monster from your Deck to your hand, and if you" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "amazement" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
        kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
