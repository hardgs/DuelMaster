-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15574615, "D.D. Jet Iron", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Cannot be Normal Summoned/Set. Must first be Special Summoned (from your hand) by sending 1 \"D.D. Esper Star Sparrow\", \"Beast-Warrior Puma\", \"Phoenix Beast Gairuda\", and \"Ironhammer the Giant\" from your hand and/or face-up from your side of the field to the Graveyard. You can Tribute this card to ta",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
