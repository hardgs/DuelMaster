-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14732294, "White Knight Lord", function(c)
  c:ignition{
    range = { "hand", "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish 3 monsters from your GY; Special Summon this card from your hand, then you can apply 1 of these effects.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 3, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Special Summon 1 \"White Knight\" or \"White Night\" monster from your hand or Deck.", "Add 1 \"White Veil\" from your Deck to your hand." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "white knight", "white night" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
      if opt == 2 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "white veil" } }, n = { min = 1, max = 1 } }, reveal = true })
      end
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card in its owner's possession is destroyed by an opponent's card: Inflict 1000 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
    end,
  }
end)
