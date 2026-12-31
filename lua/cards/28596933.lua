-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28596933, "A Wingbeat of Giant Dragon", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Return 1 Level 5 or higher Dragon-Type monster you control to the hand, and if you do, destroy all Spell and Trap Cards on the field.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "me", where = "monster", filter = { race = "Dragon", kind = "monster", levelMin = 5 }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
