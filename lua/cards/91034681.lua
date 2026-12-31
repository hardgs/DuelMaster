-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91034681, "Frightfur Daredevil", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card destroys an opponent's monster by battle: You can inflict 1000 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this face-up card is destroyed by battle, or leaves the field because of an opponent's card effect while its owner controls it: You can inflict 500 damage to your opponent for each \"Frightfur\" monster in your Graveyard.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
