-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85808813, "Time Stream", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "Target 1 \"Fossil\" Fusion Monster you control; Tribute it, and if you do, Special Summon 1 \"Fossil\" Fusion Monster from your Extra Deck, whose original Level is 2 higher than that monster's. (This is treated as a Fusion Summon with \"Fossil Fusion\".) During your Main Phase, except the turn this card w",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "fossil" }, kind = "monster", isFusion = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "fossil" }, kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
