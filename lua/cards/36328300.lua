-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36328300, "Ultimate Crystal Magic", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "When your \"Crystal Beast\" monster is destroyed by battle: You can send 7 \"Crystal Beast\" cards with different names from your hand, Deck and/or face-up field to the GY; Special Summon 1 \"Ultimate Crystal\" Fusion Monster from your Extra Deck. (This is treated as a Fusion Summon.) If a face-up \"Ultima",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "ultimate crystal" }, kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
