-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55008284, "The League of Uniform Nomenclature", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Select 1 face-up Level 2 or lower Normal Monster you control to activate this card. Special Summon as many cards as possible from your Deck with the same name as the selected monster.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
