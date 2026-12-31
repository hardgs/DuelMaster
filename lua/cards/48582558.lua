-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48582558, "Bounzer Guard", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 face-up \"Bounzer\" monster you control; this turn, it cannot be targeted by other card effects, or be destroyed by battle. This turn, if an opponent's monster attacks, it must target that monster for an attack if it is still on the field.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "bounzer" }, kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "cannot_be_targeted", dur = "end_turn" })
    end,
  }
end)
