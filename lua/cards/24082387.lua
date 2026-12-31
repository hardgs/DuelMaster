-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24082387, "Crop Circles", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Send any number of monsters from your side of the field to the Graveyard to activate this card. Select from your Deck 1 \"Alien\" monster whose Level is equal to the total Levels of the sent monsters, and Special Summon it. If you fail to find a monster to Special Summon, you take 2000 damage.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "damage", n = 2000, who = "me" })
    end,
  }
end)
