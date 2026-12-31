-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89628781, "Ninjitsu Art of Decoy", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 face-up \"Ninja\" monster you control; it cannot be destroyed by battle.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "ninja" }, kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
    end,
  }
end)
