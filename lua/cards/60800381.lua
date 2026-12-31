-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60800381, "Junk Warrior", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    mandatory = true,
    description = "If this card is Synchro Summoned: It gains ATK equal to the total ATK of all Level 2 or lower monsters you currently control.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "statPer", sel = { t = "event", n = { min = 1, max = 99, all = true } }, source = { t = "cards", who = "me", where = "monster", filter = { kind = "monster", levelMax = 2 } }, key = "atk", dur = "end_turn" })
    end,
  }
end)
