-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15866454, "Spiritualism", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Return 1 Spell/Trap Card your opponent controls to the hand. This card's activation and effect cannot be negated.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "opponent", where = "spelltrap", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
