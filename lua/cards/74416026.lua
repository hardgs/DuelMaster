-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74416026, "Frightfur March", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When an opponent's Spell/Trap Card, or monster effect, is activated that targets a \"Frightfur\" monster(s) you control: Negate the activation, and if you do, destroy that card, then you can send 1 of the targeted \"Frightfur\" monsters to the Graveyard, and if you do, Special Summon 1 Level 8 or higher",
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "frightfur" }, kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "frightfur" }, kind = "monster", levelMin = 8, isFusion = true }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
