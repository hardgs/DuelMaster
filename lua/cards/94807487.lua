-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(94807487, "Rising Sun Slash", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Equip only to a \"Utopia\" monster. It cannot be destroyed by card effects. Each time an attack is negated, place 1 Rising Sun Counter on this card. The equipped monster gains 500 ATK for each Rising Sun Counter on this card.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "utopia" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
    end,
  }
end)
