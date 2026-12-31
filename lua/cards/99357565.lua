-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99357565, "D Cubed", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    mandatory = true,
    description = "If this card is Normal Summoned: It is also treated as a \"Destiny HERO\" monster while face-up on the field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "You can discard up to 2 cards; Special Summon \"D Cubed\" from your hand, Deck, an", "If this card is destroyed by battle or card effect: You can send 1 \"Destiny HERO" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "d cubed" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "destiny hero" }, kind = "monster", excludeSelf = true }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
      if opt == 2 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "destiny hero" }, kind = "monster" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
