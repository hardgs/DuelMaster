-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24672164, "Bloom Prima the Melodious Choir", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 300 ATK for each Fusion Material used for its Fusion Summon.",
    stat = { atk = function(g, t) return 300 * #kit.candidates({ t = "cards", who = "both", where = "field", filter = {} }, g) end },
  }
  c:continuous{
    range = { "monster" },
    description = "This card can make a second attack during each Battle Phase.",
    props = { "attack_twice" },
  }
  c:ignition{
    range = { "grave" },
    description = "If this Fusion Summoned card is sent to the Graveyard: You can target 1 \"Melodious\" monster in your Graveyard; add it to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "melodious" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
