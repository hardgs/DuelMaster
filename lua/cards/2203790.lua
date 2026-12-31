-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2203790, "XX-Saber Hyunlei", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    description = "When this card is Synchro Summoned, you can select and destroy up to 3 Spell or Trap Cards on the field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spell" }, n = { min = 1, max = 3 } } })
    end,
  }
end)
