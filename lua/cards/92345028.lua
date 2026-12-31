-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92345028, "Fury of Fire", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(This card is always treated as a \"Salamangreat\" card.)\nSpecial Summon up to 2 \"Salamangreat\" monsters with different names from your hand and/or GY in Defense Position, but their effects are negated, also, for the rest of this turn after this card resolves, you can only Special Summon from the Extr",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "salamangreat" }, kind = "monster" }, n = { min = 2, max = 2 } }, pos = "defense" })
    end,
  }
end)
