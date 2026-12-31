-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52601736, "Inzektor Hopper", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "While this card is equipped to a monster: You can send this Equip Card to the Graveyard; the monster it was equipped to can attack your opponent directly this turn.",
    condition = function(g) return g:flag(g.card, "equip") ~= nil end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
