-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46169154, "War Rock Orpis", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control no monsters, or all monsters you control are Warrior monsters, you can Normal Summon this card without Tributing.",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your EARTH Warrior monster battles, after damage calculation: You can send 1 EARTH Warrior monster from your Deck to the GY, except \"War Rock Orpis\", then all \"War Rock\" monsters you currently control gain 200 ATK until the end of your opponent's turn.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { race = "Warrior", attribute = "EARTH", kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "war rock orpis", "war rock" }, race = "Rock", kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = 200, dur = "end_turn" })
    end,
  }
end)
