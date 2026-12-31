-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28781003, "Raider's Knight", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(This card is always treated as a \"The Phantom Knights\" and \"Raidraptor\" card.)\nYou can detach 1 material from this card; Special Summon from your Extra Deck, 1 \"The Phantom Knights\", \"Raidraptor\", or \"Xyz Dragon\" Xyz Monster that is 1 Rank higher or lower than this card, by using this face-up card ",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
