-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80637190, "Spyder Spider", function(c)
  c:ignition{
    range = { "grave" },
    description = "When this card destroys an opponent's Defense Position monster by battle, you can select and Special Summon 1 Level 4 or lower Insect-Type monster from your Graveyard.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { race = "Insect", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
