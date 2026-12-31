-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37011715, "Miraculous Rebirth", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Activate only as Chain Link 4 or higher. Select 1 monster from either player's Graveyard and Special Summon it. You cannot activate this card if multiple cards/effects with the same name are in that Chain.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
