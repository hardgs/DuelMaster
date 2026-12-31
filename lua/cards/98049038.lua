-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98049038, "Stealthroid", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card attacks, destroy 1 Spell or Trap Card at the end of the Battle Phase if you control another \"roid\" monster.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "roid" }, kind = "spell", excludeSelf = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
