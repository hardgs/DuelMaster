-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3966653, "Flower Cardian Boardefly", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can banish 1 \"Flower Cardian\" monster from your Graveyard; until the end of your opponent's next turn, your opponent cannot activate effects of cards in the Graveyard, also they cannot Special Summon monsters from the Graveyard.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "flower cardian" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
