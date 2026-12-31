-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19847532, "Infernal Flame Emperor", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "tribute_summoned",
    description = "When this card is Tribute Summoned, you can remove from play up to 5 FIRE monsters in your Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "Destroy a number of Spell/Trap Cards on the field equal to the number of monsters removed from play for this effect.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
