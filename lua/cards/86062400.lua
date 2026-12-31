-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86062400, "Xyz Avenger", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card is unaffected by the effects of Xyz Monsters.",
    props = { "indestructible_effect" },
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "When this card is destroyed by battle with an Xyz Monster and sent to the Graveyard: Activate 1 of these effects, depending on the Rank of the Xyz Monster that destroyed this card; \u{25cf} Rank 3 or lower: Your opponent sends 1 card from their Extra Deck to the Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Rank 4: Choose 1 card in your opponent's Extra Deck and send it to the Graveyard", "Rank 5 or higher: Your opponent sends as many cards from their Extra Deck to the" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toGrave", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
      end
    end,
  }
end)
