-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12686296, "Arcana Force EX - The Chaos Ruler", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    description = "If this card is Special Summoned: Toss a coin.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Heads: Special Summon 1 Level 10 \"Arcana Force\" monster from your hand or Deck, ", "Tails: Add 1 card from your Deck to your hand that has a coin tossing effect. Wh" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "arcana force" }, kind = "monster", level = 10 }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
      if opt == 2 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = {}, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
end)
