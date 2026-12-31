-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5795882, "Vampire's Domain", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Once per turn: You can pay 500 LP; during your Main Phase this turn, you can Normal Summon 1 \"Vampire\" monster in addition to your Normal Summon/Set. (Even if this card leaves the field. You can only gain this effect once per turn.) Each time your \"Vampire\" monster inflicts battle damage to your opp",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
