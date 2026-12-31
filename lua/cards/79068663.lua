-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79068663, "Junk Barrage", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 1,
    event = "destroyed",
    description = "When the equipped monster destroys a monster by battle and sends it to the Graveyard: Inflict damage to your opponent equal to half the destroyed monster's ATK in the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
