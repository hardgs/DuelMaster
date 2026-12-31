-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9113513, "Ostinato", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control no monsters: Fusion Summon 1 \"Melodious\" Fusion Monster from your Extra Deck, using 2 monsters from your hand and/or Deck as Fusion Material.",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "fusion", sel = { t = "search", who = "me", where = "extra", filter = { names = { "melodious" }, kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = { "deck", "hand" }, filter = { kind = "monster" }, n = { min = 2, max = 2 } } })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "During the End Phase of this turn, destroy the monster Fusion Summoned by this effect, and if you do, if all the Fusion Materials that were used for its Fusion Summon are in your GY, you can Special Summon all of them.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
