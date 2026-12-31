-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64726269, "Star Seraph Scale", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "special_summoned",
    description = "When this card is Special Summoned: You can Special Summon 1 \"Star Seraph\" monster from your hand, then you can place 1 LIGHT monster from your Graveyard on top of your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Once per turn, while this card has Xyz Material, if a monster(s) is Special Summ" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
    end,
  }
end)
