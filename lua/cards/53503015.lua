-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53503015, "Frozen Rose", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Send 1 face-up monster you control to the GY; apply this effect, depending on the Type it had on the field.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { kind = "monster", faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Plant: During the End Phase of this turn, draw 2 cards, then discard 1 card.", "Non-Plant: Add 1 Level 4 or lower Plant monster from your Deck to your hand." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "draw", n = 2, who = "me" })
        kit.op(g, { op = "discard", n = 1, filter = {} })
      end
      if opt == 2 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Plant", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
