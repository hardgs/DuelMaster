-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81128478, "Lair Wire", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Remove from play 1 Insect-Type monster from your Graveyard and select 1 monster your opponent controls. Destroy the selected monster.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
