-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70780151, "Thought Ruler Archfiend", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    description = "If this card destroys a monster by battle and sends it to the Graveyard: Gain LP equal to that monster's original ATK in the Graveyard.",
    condition = function(g) return kit.self_ok(g, "by") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "when a Spell/Trap Card is activated that targets exactly 1 Psychic-Type monster (and no other cards): You can pay 1000 LP; negate the activation, and if you do, destroy it.",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
