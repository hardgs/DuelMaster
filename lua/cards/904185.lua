-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(904185, "Vertical Landing", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Tribute any number of WIND monsters, except Tokens; Special Summon an equal number of \"Mecha Phantom Beast Tokens\" (Machine-Type/WIND/Level 3/ATK 0/DEF 0).",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { attribute = "WIND", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "equal number of \"Mecha Phantom Beast Tokens", atk = 0, def = 0, level = 3, attribute = "WIND" })
    end,
  }
end)
