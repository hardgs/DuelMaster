-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13438207, "Blossom Bombardment", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When a Plant-Type monster you control destroys an opponent's monster by battle and sends it to the Graveyard: Inflict damage to your opponent equal to the destroyed monster's ATK in the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
