-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38124994, "Fluffal Rabbit", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the Graveyard as a Fusion Material for a Fusion Summon: You can target 1 \"Edge Imp Sabres\" or 1 \"Fluffal\" monster in your Graveyard, except \"Fluffal Rabbit\"; add it to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "edge imp sabres", "fluffal", "fluffal rabbit" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
