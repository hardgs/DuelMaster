-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58203736, "Sea Stealth II", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "This card's name becomes \"Umi\" while on the field or in the GY. Your opponent cannot target WATER monsters you control with non-WATER monster effects. At the start of the Battle Phase: You can Special Summon from your hand or GY, 1 monster that mentions \"Umi\", or 1 WATER Normal Monster, in Defense P",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
