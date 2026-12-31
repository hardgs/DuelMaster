-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73648243, "Sand Moth", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this face-down Defense Position card is destroyed and sent to the Graveyard, except by battle, switch the original ATK and DEF of this card and Special Summon it.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
