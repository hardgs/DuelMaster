-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60375194, "Vendread Daybreak", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent controls more cards than you do: Choose 1 Ritual Summoned \"Vendread\" monster you control, and destroy all cards on the field, except the chosen monster. It cannot attack directly while it remains face-up on the field.",
    condition = function(g) return (#g:monsters(g.opponent) + #g:spellTraps(g.opponent)) > (#g:monsters(g.player) + #g:spellTraps(g.player)) end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "cannot_attack", dur = "end_turn" })
    end,
  }
end)
