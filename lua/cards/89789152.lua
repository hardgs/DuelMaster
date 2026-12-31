-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89789152, "Tachyon Spiral Galaxy", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 Dragon \"Galaxy\" monster you control; until the end of this turn, it cannot be destroyed by battle, also it is unaffected by other card effects, except its own. If you control a \"Galaxy-Eyes Tachyon Dragon\" monster, you can activate this card from your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "galaxy" }, race = "Dragon", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
    end,
  }
end)
