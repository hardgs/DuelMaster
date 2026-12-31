-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(101303084, "Mercurium the Living Quicksilver", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "xyz_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Xyz Summoned: You can attach 1 monster from your Deck to this card as material.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
