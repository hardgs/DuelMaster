-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78509901, "Blade Garoodia the Cubic Beast", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card can make a second attack during each Battle Phase.",
    props = { "attack_twice" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_destroyed",
    description = "When this card destroys a monster by battle: You can target up to 3 \"Vijam the Cubic Seed\" in your Graveyard; send this card to the Graveyard, and if you do, Special Summon them, then you can add 1 \"Buster Gundil the Cubic Behemoth\" from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "by") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 3 }, where = "grave", who = "me", filter = { names = { "vijam the cubic seed" } } })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "buster gundil the cubic behemoth" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
