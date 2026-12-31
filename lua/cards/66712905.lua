-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66712905, "Runick Dispelling", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects, but skip your next Battle Phase after activation; \u{25cf} If your opponent adds a card(s) from their Deck to their hand, except during the Draw Phase, discard 1 random card from their hand, then banish the top 2 cards of their Deck.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Special Summon 1 \"Runick\" monster from your Extra Deck to the Extra Monster Zone" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "runick" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
