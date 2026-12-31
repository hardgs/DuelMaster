-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43382198, "Card Crawl", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can choose either 5, 10, or 15 and banish (face-down) the same number of cards from the top your Deck, then target 1 face-up monster on the field; apply the appropriate effect to it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "5: Its ATK/DEF become 0.", "10: Negate its effects.", "15: Banish it (face-down)." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "setStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "def", value = 0 })
      end
      if opt == 2 then
        kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
      end
      if opt == 3 then
        kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } }, faceDown = true })
      end
    end,
  }
end)
