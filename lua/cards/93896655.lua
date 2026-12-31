-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93896655, "Sunavalon Dryas", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "link_summoned",
    description = "If this card is Link Summoned in the Extra Monster Zone using \"Sunseed Genius Loci\" as material: You can add 1 \"Sunvine\" Spell/Trap from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "sunvine" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "This card cannot be targeted for attacks, but does not prevent your opponent from attacking you directly.",
    props = { "cannot_be_targeted" },
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if you take battle or effect damage: You can gain that much LP, and if you do, Special Summon 1 \"Sunvine\" monster from your Extra Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "sunvine" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
