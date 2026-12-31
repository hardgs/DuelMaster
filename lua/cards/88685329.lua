-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88685329, "Dark Eye Nightmare", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if this card would be destroyed by battle, you can banish 1 Trap from your GY instead.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { kind = "trap" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "grave", "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish up to 3 Traps from your GY; apply this effect, based on the number banished.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "1: Draw 1 card, then place 1 card from your hand on top of the Deck.", "2: Draw 1 card.", "3: Draw 2 cards, then discard 1 card." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "draw", n = 1, who = "me" })
        kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "top" })
      end
      if opt == 2 then
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
      if opt == 3 then
        kit.op(g, { op = "draw", n = 2, who = "me" })
        kit.op(g, { op = "discard", n = 1, filter = {} })
      end
    end,
  }
end)
