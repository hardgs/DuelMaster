-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71921856, "Number 79: Battlin' Boxer Nova Kaiser", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 100 ATK for each Xyz Material attached to it.",
    stat = { atk = function(g, t) return 100 * #kit.candidates({ t = "cards", who = "both", where = "field", filter = { isXyz = true } }, g) end },
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card you control is destroyed by your opponent's card (by battle or card effect) and sent to your Graveyard: You can target Level 4 or lower \"Battlin' Boxer\" monsters in your Graveyard, up to the number of Xyz Materials this card had on the field; Special Summon those targets.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = { names = { "battlin' boxer" }, kind = "monster", levelMax = 4, isXyz = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
