-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77307161, "Trickstar Bloom", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "link_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Link Summoned: You can make your opponent draw 1 card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "opponent" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a face-up \"Trickstar\" monster this card points to is destroyed by battle or card effect: You can inflict 200 damage to your opponent for each card in their hand.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 200, who = "opponent" })
    end,
  }
end)
