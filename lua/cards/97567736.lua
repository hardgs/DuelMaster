-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97567736, "Edge Imp Tomahawk", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can send 1 \"Edge Imp\" monster from your hand to the Graveyard; inflict 800 damage to your opponent.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = { names = { "edge imp" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 800, who = "opponent" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can send 1 \"Edge Imp\" monster from your Deck to the Graveyard, except \"Edge Imp Tomahawk\"; this card's name becomes the sent monster's name, until the End Phase.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "edge imp" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
