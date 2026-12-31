-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63746411, "Number 106: Giant Hand", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "when a monster effect is activated on your opponent's field (except during the Damage Step): You can detach 2 Xyz Materials from this card, then target 1 Effect Monster your opponent controls; while this card is face-up on the field, that Effect Monster's effects are negated, also it cannot change i",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", isEffect = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
