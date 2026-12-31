-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1735088, "Wind-Up Zenmaintenance", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    description = "If this card is destroyed and sent to the GY: You can target 1 \"Wind-Up\" Xyz Monster you control; attach this card to it as material.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "wind-up" }, kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "If this card is Link Summoned: You can add 1 \"Wind-Up\" card from your Deck to yo", "You can banish 1 face-up \"Wind-Up\" monster you control, face-down; Special Summo" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "wind-up" } }, n = { min = 1, max = 1 } }, reveal = true })
      end
      if opt == 2 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "wind-up" }, kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
