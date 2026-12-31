-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59546528, "Dance Princess of the Ice Barrier", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "Once per turn, if you control another face-up \"Ice Barrier\" monster, you can reveal any number of \"Ice Barrier\" monsters in your hand to select an equal number of Set Spell/Trap cards your opponent controls. Return the selected Set Spell/Trap cards your opponent controls to the hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "opponent", where = "spelltrap", filter = { kind = "spelltrap", faceUp = false }, n = { min = 1, max = 1 } } })
    end,
  }
end)
