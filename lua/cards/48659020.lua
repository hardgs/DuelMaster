-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48659020, "Spirit Caller", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: You can Special Summon 1 Level 3 or lower Normal Monster from your Graveyard to your side of the field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster", levelMax = 3, isNormal = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
