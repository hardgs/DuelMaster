-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46037213, "Guardian Tryce", function(c)
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    mandatory = true,
    description = "When this card is destroyed and sent to the Graveyard: Special Summon the monster from the Graveyard that was used for its Tribute Summon.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
