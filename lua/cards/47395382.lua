-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47395382, "Fabled Ragin", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    description = "When this card is Synchro Summoned: You can draw until you have 2 cards in your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
