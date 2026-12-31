-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75191028, "GMX - COMPREX", function(c)
  c:ignition{
    range = { "monster" },
    description = "Gains these effects based on the number of Dinosaur monsters used as Fusion Material for this card.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if you excavate a card(s) by a \"GMX\" card effect: You can destroy all other monsters on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
