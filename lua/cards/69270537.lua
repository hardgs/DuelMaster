-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69270537, "Contact Out", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Return 1 \"Neos\" Fusion Monster you control to the Extra Deck. If all the Fusion Material Monsters listed on that Fusion Monster are in your Deck, you can Special Summon them.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "neos" }, kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, pos = "shuffle" })
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
