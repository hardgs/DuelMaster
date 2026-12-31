-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22205600, "Chain Whirlwind", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when a card on the field is destroyed by a card effect. Select 2 Spell/Trap Cards on the field and destroy them.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
