-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6459419, "Amazoness Shamanism", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "Destroy all face-up \"Amazoness\" monsters you control. Then, you can Special Summon any number of Level 4 or lower \"Amazoness\" monsters from your Graveyard in face-up Defense Position, up to the number of monsters destroyed by this effect.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "amazoness" }, kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "amazoness" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
