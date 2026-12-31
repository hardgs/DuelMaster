-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40884383, "Chopman the Desperate Outlaw", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flip_summoned",
    description = "When this card is Flip Summoned, you can equip 1 Equip Spell Card in your Graveyard to this card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
