-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27383110, "Dawn of the Herald", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "This card is used to Ritual Summon \"Herald of Perfection\". You must also Tribute monsters from your hand or field whose total Levels equal exactly 6. When \"Herald of Perfection\" is Ritual Summoned by this card's effect: You can banish this card from your Graveyard, then target 1 of the monsters in y",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster" } }) == false then return false end
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
