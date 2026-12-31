-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76922029, "Don Zaloog", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_end",
    description = "When this card inflicts battle damage to your opponent: You can activate 1 of these effects; \u{25cf} Discard 1 random card from their hand.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Send the top 2 cards of their Deck to the GY." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "deck", filter = {}, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
