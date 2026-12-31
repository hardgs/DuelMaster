-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22751868, "Karakuri Showdown Castle", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When this face-up card on the field is destroyed and sent to the Graveyard, you can select 1 Level 4 or higher \"Karakuri\" monster in your Graveyard, and Special Summon it.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
