-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27944249, "Windaar, Sage of Gusto", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_destroyed",
    description = "When this card destroys a monster by battle and sends it to the Graveyard: You can target 1 Level 3 or lower \"Gusto\" monster in your Graveyard; Special Summon that target in face-up Defense Position.",
    condition = function(g) return kit.self_ok(g, "by") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "gusto" }, kind = "monster", levelMax = 3 } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
