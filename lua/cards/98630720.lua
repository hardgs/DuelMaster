-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98630720, "Borrelend Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle or card effects, also neither player can target this card with monster effects.",
    props = { "indestructible_battle" },
  }
  c:quick{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 Effect Monster on the field and 1 \"Rokket\" monster in your GY; negate the effects of that monster on the field, and if you do, Special Summon that monster from your GY.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = { names = { "rokket" }, kind = "monster", isEffect = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
