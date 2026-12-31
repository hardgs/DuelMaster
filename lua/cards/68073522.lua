-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68073522, "Soul Absorption", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "banished",
    mandatory = true,
    description = "If a card(s) is banished: Gain 500 LP for each.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
