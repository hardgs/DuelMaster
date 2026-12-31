-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15520842, "Photon Hand", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a \"Photon\" or \"Galaxy\" monster: Pay 1000 LP, then target 1 monster your opponent controls; take control of it. If you do not control \"Galaxy-Eyes Photon Dragon\" at activation, you can only target an Xyz Monster.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "target", n = { min = 1, max = 99, all = true } }, who = "me" })
    end,
  }
end)
