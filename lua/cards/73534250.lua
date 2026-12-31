-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73534250, "Blackwing - Tornado the Reverse Wind", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned while your opponent controls a Special Summoned monster: You can target 1 \"Blackwing\" Tuner in your Graveyard; you cannot Special Summon monsters from the Extra Deck for the rest of this turn, except \"Blackwing\" monsters, also Special Summon that monster, but its ef",
    condition = function(g) return kit.self_ok(g, "card") and #kit.candidates({ t = "cards", who = "opponent", where = "field", filter = { kind = "monster" } }, g) > 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "blackwing" }, isTuner = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
