-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48092532, "D.D. Survivor", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "banished",
    description = "During the End Phase, if this card was banished while face-up, on your side of the field, this turn: Special Summon this banished card. This effect can only activate once per turn.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "banished", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
