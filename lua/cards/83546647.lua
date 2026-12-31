-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83546647, "Wolf in Sheep's Clothing", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Activate only when you take Battle Damage from your opponent's monster's direct attack. Reveal 1 Level 1 monster in your hand. Special Summon it from your hand, and 1 monster with the same name from your Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
