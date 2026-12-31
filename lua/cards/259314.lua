-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(259314, "Inzektor Gauntlet", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 face-up \"Inzektor\" monster you control; equip this card to that target. It gains 1000 DEF, and cannot be destroyed by your opponent's card effects.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "inzektor" }, kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, dur = "end_turn", def = 1000 })
    end,
  }
end)
