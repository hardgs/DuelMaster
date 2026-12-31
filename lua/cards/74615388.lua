-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74615388, "Laevatein, Generaider Boss of Shadows", function(c)
  c:continuous{
    range = { "monster" },
    description = "Monsters your opponent controls lose 1000 ATK/DEF.",
    stat = { atk = -1000, def = -1000 },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ kind = "monster" }, t, g) end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "You can Tribute this Xyz Summoned card; Special Summon 1 non-Fairy \"Generaider\" Xyz Monster from your Extra Deck, then you can attach cards from any field and/or GYs to that Special Summoned monster as material, up to the number of materials this card had.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "generaider" }, race = "Fairy", kind = "monster", isXyz = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
