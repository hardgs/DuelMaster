-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56252810, "Assault Revival", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Remove from play 1 \"Assault Mode Activate\" from your Graveyard. Destroy all monsters you control and Special Summon 1 \"/Assault Mode\" monster from your Graveyard, ignoring its Summoning conditions. Its effect(s) is negated, and it cannot be Tributed. If it is removed from the field, remove it from p",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "/assault mode" }, kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
