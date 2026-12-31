-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62420419, "Reshef the Dark Being", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card can only be Ritual Summoned with the Ritual Spell Card, \"Final Ritual of the Ancients\". Once per turn, by discarding 1 Spell Card from your hand, take control of 1 monster on your opponent's side of the field until the end of this turn.",
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, who = "me" })
    end,
  }
end)
