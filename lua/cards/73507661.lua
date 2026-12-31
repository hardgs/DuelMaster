-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73507661, "Fairy Wind", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Destroy as many face-up Spell/Trap Cards on the field as possible (other than this card), and if you do, each player takes damage equal to the total number of cards destroyed by this effect x 300.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spelltrap", faceUp = true, excludeSelf = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
