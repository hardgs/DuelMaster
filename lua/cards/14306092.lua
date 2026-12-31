-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14306092, "Shark Caesar", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can detach 1 Xyz Material from this card; place 1 Shark Counter on this card.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Shark", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "If this card attacks or is attacked, it gains 1000 ATK for each Shark Counter on it, during the Damage Step only.",
    stat = { atk = function(g, t) return 1000 * #kit.candidates({ t = "cards", who = "both", where = "field", filter = {} }, g) end },
  }
end)
