-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89181369, "Stardust Shimmer", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Select 1 Dragon-Type Synchro Monster in your Graveyard. Remove from play other monsters in your Graveyard whose total Levels equal the Level of the selected monster and Special Summon it from the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
