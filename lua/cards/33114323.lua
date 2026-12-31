-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33114323, "Metalsilver Armor", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "As long as you control the monster equipped with this card, your opponent cannot use the effect of a Spell, Trap, or Effect Monster that targets 1 monster, except the equipped monster.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
