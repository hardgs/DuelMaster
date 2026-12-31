-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61850482, "Level Modulation", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Your opponent draws 2 cards. Special Summon 1 \"LV\" monster from your Graveyard, ignoring the Summoning conditions. The monster that was Special Summoned by this effect cannot attack, nor activate or apply its effect this turn.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "opponent" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "lv" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
