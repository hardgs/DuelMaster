-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50139096, "Ruin, Angel of Oblivion", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "ritual_summoned",
    mandatory = true,
    description = "If this card is Ritual Summoned: It can make up to 2 attacks on monsters during each Battle Phase this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent to the GY: You can target 1 Ritual Monster you control; while it is face-up on your field, your opponent cannot activate cards or effects when your Ritual Monsters declare an attack.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", isRitual = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
    end,
  }
end)
