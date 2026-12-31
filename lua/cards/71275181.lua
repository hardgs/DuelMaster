-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71275181, "Fifty Fifty?", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Take 1 monster and 2 Traps from your Deck and reveal them, your opponent randomly picks 1 and you look at the remaining 2 to banish 1 Trap from it, then your opponent chooses 1 of these effects for you to apply.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Reveal the card picked by your opponent, and if it was a monster, add it to your", "Reveal the card that was not picked by your opponent nor banished by you, and if" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
        kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "shuffle" })
      end
      if opt == 2 then
        kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "shuffle" })
      end
    end,
  }
end)
