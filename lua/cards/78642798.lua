-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78642798, "Golden-Eyes Idol", function(c)
  c:trigger{
    range = { "banished" },
    speed = 1,
    event = "banished",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is banished, or sent to the GY by card effect: You can target 1 Effect Monster your opponent controls; equip that Effect Monster to 1 \"Eyes Restrict\" or \"Relinquished\" monster you control that cannot be Normal Summoned.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", isEffect = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
