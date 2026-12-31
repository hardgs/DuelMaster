-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63804637, "Melodious Illusion", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 \"Melodious\" monster you control; this turn, that face-up monster you control is unaffected by your opponent's Spell/Trap effects, and it can make a second attack during each Battle Phase.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "melodious" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "attack_twice", dur = "end_turn" })
    end,
  }
end)
