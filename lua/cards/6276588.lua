-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6276588, "Karakuri Ninja mdl 919 \"Kuick\"", function(c)
  c:ignition{
    range = { "grave" },
    description = "When this card destroys an opponent's monster by battle and sends it to the Graveyard, select 1 Level 4 or lower \"Karakuri\" monster in your Graveyard, and Special Summon it in face-up Defense Position.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
