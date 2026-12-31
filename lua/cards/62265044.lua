-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62265044, "Dragon Ravine", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can discard 1 card, then activate 1 of these effects; \u{25cf} Add 1 Level 4 or lower \"Dragunity\" monster from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Send 1 Dragon monster from your Deck to the GY." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
