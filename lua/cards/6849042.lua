-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6849042, "Super-Ancient Dinobeast", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute Summon this card in face-up Attack Position by Tributing 1 Dinosaur monster.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Dinosaur", kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "When a Dinosaur monster(s) is Special Summoned from your GY while this monster is on the field (except during the Damage Step): You can draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
