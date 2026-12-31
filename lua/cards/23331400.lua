-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23331400, "Link Streamer", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a Cyberse monster(s) is Normal or Special Summoned to your field while this monster is on the field (except during the Damage Step): You can Special Summon 1 \"Data Token\" (Cyberse/LIGHT/Level 1/ATK 0/DEF 0).",
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Data", atk = 0, def = 0, level = 1, attribute = "LIGHT" })
    end,
  }
end)
