-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8396952, "Arcana Force I - The Magician", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    mandatory = true,
    description = "When this card is Summoned, toss a coin: \u{25cf} Heads: When a Spell Card is activated, this card's ATK becomes double its original ATK until the End Phase of that turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Tails: When a Spell Card is activated, your opponent gains 500 Life Points." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "heal", n = 500, who = "me" })
      end
    end,
  }
end)
