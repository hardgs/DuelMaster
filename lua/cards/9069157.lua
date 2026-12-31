-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9069157, "Dragonroid", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can discard this card, then activate 1 of these effects; \u{25cf} Add 1 non-WIND \"roid\" monster from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "This turn, the activation of your cards and effects that include an effect that " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
      end
    end,
  }
end)
